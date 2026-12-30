import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;

import '../../core/utils/spotify_id.dart';
import '../../models/downloaded_track.dart';
import '../../models/track.dart';
import '../protocol/pinned_audio.dart';
import '../protocol/track_audio_loader.dart';

/// Download state of one track, for menus and the library.
enum TrackDownloadState { none, downloading, downloaded, error }

/// Downloads tracks for offline use and keeps the list of them.
///
/// A download is the normal track load ([TrackAudioSource.load] waits for
/// the whole file) followed by pinning the resulting cache file (see
/// [PinnedAudio]) so cache eviction and cache clearing never delete it.
/// The list itself is a JSON file in the app support directory; the audio
/// stays in the cache directory it was downloaded into.
///
/// Removing a download unpins and deletes the file, unless another download
/// shares the same file or the file is currently in use (playing), in which
/// case it simply becomes ordinary cache again.
class TrackDownloadService extends ChangeNotifier {
  final TrackAudioSource? _source;
  final File _indexFile;

  /// Whether a cache file is currently in use (playing / loading), so
  /// removal does not delete it from under the player.
  final bool Function(String path)? _isFileInUse;

  /// Download-quality setting (highest bitrate to download); read on every
  /// download so a Settings change applies to the next one. Null keeps
  /// the highest tier.
  final int Function()? _qualityBitrate;

  /// Called after a download is pinned, so the caller can acquire the
  /// persistent offline license for it (Android Widevine). Best-effort:
  /// failures are the callback's own concern and never fail the download.
  final Future<void> Function(LoadedAudio audio)? _onDownloaded;

  final Map<String, DownloadedTrack> _downloads = {};
  final Map<String, double> _progress = {};
  final Map<String, Object> _errors = {};
  Future<void> _saveChain = Future.value();
  bool _loaded = false;
  bool _disposed = false;

  TrackDownloadService({
    required this._source,
    required this._indexFile,
    this._isFileInUse,
    this._qualityBitrate,
    this._onDownloaded,
  });

  /// Whether downloads can run at all (a track source is wired up).
  bool get isAvailable => _source != null;

  /// Downloaded tracks, newest first.
  List<DownloadedTrack> get downloads {
    final list = _downloads.values.toList()
      ..sort((a, b) => b.downloadedAt.compareTo(a.downloadedAt));
    return List.unmodifiable(list);
  }

  int get totalSizeBytes =>
      _downloads.values.fold(0, (sum, track) => sum + track.sizeBytes);

  DownloadedTrack? downloadOf(String trackId) => _downloads[trackId];

  bool isDownloaded(String trackId) => _downloads.containsKey(trackId);

  bool isDownloading(String trackId) => _progress.containsKey(trackId);

  /// Download progress 0..1 while downloading, otherwise null.
  double? progressOf(String trackId) => _progress[trackId];

  TrackDownloadState stateOf(String trackId) {
    if (_progress.containsKey(trackId)) {
      return TrackDownloadState.downloading;
    }
    if (_downloads.containsKey(trackId)) {
      return TrackDownloadState.downloaded;
    }
    if (_errors.containsKey(trackId)) return TrackDownloadState.error;
    return TrackDownloadState.none;
  }

  /// Loads the persisted list. Records whose file is gone are dropped;
  /// records whose pin marker is gone are re-pinned (the file is still
  /// there, only the protection was lost).
  Future<void> load() async {
    if (_loaded) return;
    _loaded = true;
    try {
      if (!await _indexFile.exists()) return;
      final decoded = jsonDecode(await _indexFile.readAsString());
      final entries = decoded is Map<String, dynamic>
          ? decoded['downloads']
          : null;
      if (entries is! List) return;
      var changed = false;
      for (final entry in entries) {
        final track = DownloadedTrack.fromJson(entry);
        if (track == null) {
          changed = true;
          continue;
        }
        final file = File(track.filePath);
        if (!file.existsSync() || file.lengthSync() <= 0) {
          changed = true;
          continue;
        }
        _downloads[track.id] = track;
        if (!PinnedAudio.isPinnedPath(track.filePath)) {
          changed = true;
          try {
            await PinnedAudio.pin(
              track.filePath,
              trackId: _pinTrackId(track.id),
              durationMs: track.durationMs > 0 ? track.durationMs : null,
            );
          } catch (_) {
            // Still listed; the next download of it re-pins.
          }
        }
      }
      if (changed) await _save();
    } catch (error) {
      debugPrint('[downloads] could not read the download list: $error');
    }
    _notify();
  }

  /// Downloads [track] for offline use. Returns true when the track is
  /// downloaded (including when it already was); false on failure, with the
  /// state left at [TrackDownloadState.error] so the menu can offer a retry.
  Future<bool> download(SpotifyTrack track) async {
    final source = _source;
    if (source == null || track.id.isEmpty) return false;
    final existing = _downloads[track.id];
    final quality = _qualityBitrate?.call() ?? 256000;
    // Already downloaded at (or above) the chosen tier: nothing to do. A
    // lower-tier (or unknown-tier) download is re-downloaded so it
    // upgrades to the chosen quality.
    if (existing != null && (existing.bitrate ?? 0) >= quality) return true;
    if (_progress.containsKey(track.id)) return false;
    _errors.remove(track.id);
    _progress[track.id] = 0;
    _notify();
    try {
      final audio = await source.load(
        track.uri.startsWith('spotify:episode:') ? track.uri : track.id,
        maxBitrate: quality,
        progress: (value) {
          final current = _progress[track.id];
          if (current == null) return;
          final next = value.clamp(0.0, 1.0);
          _progress[track.id] = next;
          // Only whole-percent changes are visible; notifying on every
          // downloaded chunk would rebuild listeners constantly.
          if ((next * 100).round() != (current * 100).round()) _notify();
        },
      );
      final file = audio.file;
      if (!file.existsSync() || file.lengthSync() <= 0) {
        throw StateError('downloaded file is missing: ${file.path}');
      }
      final format = audio.playbackInfo.format;
      await PinnedAudio.pin(
        file.path,
        trackId: _pinTrackId(track.id),
        durationMs:
            audio.durationMs ??
            (track.durationMs > 0 ? track.durationMs : null),
        bitrate: audio.playbackInfo.bitrate,
        format: format is int ? format : null,
      );
      _downloads[track.id] = DownloadedTrack.fromTrack(
        track,
        filePath: file.path,
        fileIdHex:
            audio.emeContent?.fileIdHex ??
            p.basenameWithoutExtension(file.path),
        sizeBytes: file.lengthSync(),
        downloadedAt: DateTime.now(),
        bitrate: audio.playbackInfo.bitrate,
      );
      // Upgrading replaced the old lower-tier file: unpin and delete it
      // unless it is the same file or another download shares it.
      if (existing != null &&
          !p.equals(existing.filePath, file.path) &&
          !_downloads.values.any(
            (other) =>
                other.id != track.id &&
                p.equals(other.filePath, existing.filePath),
          ) &&
          !(_isFileInUse?.call(existing.filePath) ?? false)) {
        await PinnedAudio.unpin(existing.filePath);
        for (final suffix in const [
          '',
          '.done',
          '.m3u8',
          '.part',
          '.keyset',
          '.keyset-failed',
        ]) {
          try {
            await File('${existing.filePath}$suffix').delete();
          } on FileSystemException {
            // Sibling already gone.
          }
        }
      }
      _progress.remove(track.id);
      await _save();
      _notify();
      // Persistent offline license, so starting this download later needs
      // no license request (and no rate limit can block it). Not awaited:
      // the download is done either way.
      final onDownloaded = _onDownloaded;
      if (onDownloaded != null && audio.emeContent != null) {
        unawaited(onDownloaded(audio).catchError((Object _) {}));
      }
      return true;
    } catch (error) {
      debugPrint('[downloads] download failed for ${track.id}: $error');
      _progress.remove(track.id);
      _errors[track.id] = error;
      _notify();
      return false;
    }
  }

  /// Removes a download: drops the record, unpins, and deletes the audio
  /// file with its siblings unless another download shares it or it is in
  /// use right now.
  Future<void> remove(String trackId) async {
    final track = _downloads.remove(trackId);
    _errors.remove(trackId);
    if (track == null) {
      _notify();
      return;
    }
    final shared = _downloads.values.any(
      (other) => p.equals(other.filePath, track.filePath),
    );
    if (!shared) {
      await PinnedAudio.unpin(track.filePath);
      if (!(_isFileInUse?.call(track.filePath) ?? false)) {
        for (final suffix in const [
          '',
          '.done',
          '.m3u8',
          '.part',
          '.keyset',
          '.keyset-failed',
        ]) {
          try {
            await File('${track.filePath}$suffix').delete();
          } on FileSystemException {
            // Sibling already gone (plain files have no .done / manifest).
          }
        }
      }
    }
    await _save();
    _notify();
  }

  Future<void> _save() {
    // Serialized: concurrent downloads finishing together must not race
    // writes to the same index file.
    _saveChain = _saveChain.then((_) async {
      try {
        await _indexFile.parent.create(recursive: true);
        final body = jsonEncode({
          'version': 1,
          'downloads': [for (final track in downloads) track.toJson()],
        });
        final part = File('${_indexFile.path}.part');
        await part.writeAsString(body, flush: true);
        await part.rename(_indexFile.path);
      } catch (error) {
        debugPrint('[downloads] could not save the download list: $error');
      }
    });
    return _saveChain;
  }

  /// The pin marker is matched against the normalized id playback uses.
  static String _pinTrackId(String trackId) {
    try {
      return SpotifyId.fromUri(trackId).toBase62();
    } catch (_) {
      return trackId;
    }
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
