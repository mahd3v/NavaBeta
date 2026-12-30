import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;

/// A downloaded ("pinned") audio file in one of the audio cache directories.
///
/// Pinning is a marker file next to the audio file (`<audio>.pin`) whose
/// contents are a small JSON record. The marker is what keeps the file out
/// of cache eviction and cache clearing: every cache maintenance path asks
/// [PinnedAudio.isPinnedPath] before deleting, and pinned bytes do not count
/// against the cache size limit (downloads are user data, not cache).
///
/// The record also carries everything playback needs to start from the file
/// alone, without asking Spotify which file a track maps to: the track id,
/// the duration and the bitrate/format the file was downloaded with. The
/// file id itself is the audio file's name (`<fileIdHex>.m4a` / `.ogg`).
class PinnedAudio {
  /// Marker suffix appended to the audio file name.
  static const String pinSuffix = '.pin';

  /// Sibling suffixes that belong to one audio file (completion marker,
  /// partial download, HLS manifest, pin marker, offline-license keySetId
  /// and its failure marker; see offline_license.dart).
  static const List<String> _siblingSuffixes = [
    '.done',
    '.part',
    '.m3u8',
    pinSuffix,
    '.keyset',
    '.keyset-failed',
  ];

  final String trackId;
  final String audioPath;
  final int? durationMs;
  final int? bitrate;

  /// The manifest format code the file was downloaded with, when known
  /// (an int for the EME path; null for plain files).
  final int? format;

  const PinnedAudio({
    required this.trackId,
    required this.audioPath,
    this.durationMs,
    this.bitrate,
    this.format,
  });

  /// The file id (hex) encoded in the audio file's name.
  String get fileIdHex => p.basenameWithoutExtension(audioPath);

  File get audioFile => File(audioPath);

  /// Whether the audio file is fully on disk. Encrypted EME files also need
  /// their `.done` marker; plain files only need to be non-empty.
  bool get isComplete {
    final file = audioFile;
    if (!file.existsSync() || file.lengthSync() <= 0) return false;
    if (audioPath.endsWith('.m4a')) {
      return File('$audioPath.done').existsSync();
    }
    return true;
  }

  /// The audio file a cache path belongs to: strips one sibling suffix
  /// (`.done`, `.part`, `.m3u8`, `.pin`) when present.
  static String audioPathFor(String path) {
    var result = path;
    var stripped = true;
    while (stripped) {
      stripped = false;
      for (final suffix in _siblingSuffixes) {
        if (result.endsWith(suffix)) {
          result = result.substring(0, result.length - suffix.length);
          stripped = true;
        }
      }
    }
    return result;
  }

  /// Whether [path] (an audio file or one of its siblings) is pinned.
  static bool isPinnedPath(String path) =>
      File('${audioPathFor(path)}$pinSuffix').existsSync();

  /// Writes the pin marker for [audioPath], replacing any previous one.
  static Future<void> pin(
    String audioPath, {
    required String trackId,
    int? durationMs,
    int? bitrate,
    int? format,
  }) async {
    final marker = File('$audioPath$pinSuffix');
    final body = jsonEncode({
      'trackId': trackId,
      'durationMs': ?durationMs,
      'bitrate': ?bitrate,
      'format': ?format,
    });
    // Renamed into place, so a half-written marker is never read.
    final part = File('${marker.path}.part');
    await part.writeAsString(body, flush: true);
    await part.rename(marker.path);
  }

  /// Removes the pin marker for [audioPath] (the audio file stays and
  /// becomes ordinary cache again).
  static Future<void> unpin(String audioPath) async {
    try {
      await File('$audioPath$pinSuffix').delete();
    } on FileSystemException {
      // Already gone; unpinning is idempotent.
    }
  }

  /// Finds the pinned file for [trackId] in [directory], or null when the
  /// track was not downloaded into it (or the file is incomplete).
  ///
  /// This is a directory scan of small marker files; it runs once per track
  /// start, only until the first match.
  static PinnedAudio? findIn(Directory directory, String trackId) {
    if (trackId.isEmpty || !directory.existsSync()) return null;
    try {
      for (final entry in directory.listSync(followLinks: false)) {
        if (entry is! File || !entry.path.endsWith(pinSuffix)) continue;
        final pinned = _read(entry);
        if (pinned == null || pinned.trackId != trackId) continue;
        // The file name must be a usable file id (whole bytes of hex);
        // anything else is not a download this app made.
        if (!RegExp(r'^(?:[0-9a-fA-F]{2})+$').hasMatch(pinned.fileIdHex)) {
          continue;
        }
        return pinned.isComplete ? pinned : null;
      }
    } on FileSystemException {
      return null;
    }
    return null;
  }

  static PinnedAudio? _read(File marker) {
    try {
      final decoded = jsonDecode(marker.readAsStringSync());
      if (decoded is! Map<String, dynamic>) return null;
      final trackId = decoded['trackId'];
      if (trackId is! String || trackId.isEmpty) return null;
      int? intOrNull(Object? value) => value is num ? value.toInt() : null;
      return PinnedAudio(
        trackId: trackId,
        audioPath: audioPathFor(marker.path),
        durationMs: intOrNull(decoded['durationMs']),
        bitrate: intOrNull(decoded['bitrate']),
        format: intOrNull(decoded['format']),
      );
    } catch (_) {
      // A corrupt marker only costs the offline fast path.
      return null;
    }
  }
}
