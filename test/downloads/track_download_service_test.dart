import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutify_app/models/album.dart';
import 'package:flutify_app/models/artist.dart';
import 'package:flutify_app/models/audio_playback_info.dart';
import 'package:flutify_app/models/image.dart';
import 'package:flutify_app/models/track.dart';
import 'package:flutify_app/services/audio/audio_engine.dart';
import 'package:flutify_app/services/downloads/track_download_service.dart';
import 'package:flutify_app/services/protocol/eme_track_audio_source.dart';
import 'package:flutify_app/services/protocol/pinned_audio.dart';
import 'package:flutify_app/services/protocol/track_audio_loader.dart';
import 'package:flutify_app/services/protocol/track_metadata.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:path/path.dart' as p;

const trackId = '0000000000000000000001';
const fileId = '1111111111111111111111111111111111111111';

SpotifyTrack sampleTrack() => const SpotifyTrack(
  id: trackId,
  name: 'Song',
  uri: 'spotify:track:$trackId',
  artists: [SpotifyArtist(id: 'artist1', name: 'Artist')],
  album: SpotifyAlbum(
    id: 'album1',
    name: 'Album',
    images: [SpotifyImage(url: 'https://example.test/cover.jpg')],
  ),
  durationMs: 123000,
);

/// A track source that "downloads" by writing an EME-style cache file
/// (encrypted m4a + .done marker + manifest) into [cacheRoot].
class FakeDownloadSource implements TrackAudioSource {
  final Directory cacheRoot;
  bool fail = false;
  int loads = 0;
  int? lastMaxBitrate;

  FakeDownloadSource(this.cacheRoot);

  File get audioFile =>
      File(p.join(cacheRoot.path, 'eme_audio', '$fileId.m4a'));

  @override
  Future<LoadedAudio> load(
    String trackIdOrUri, {
    void Function(double progress)? progress,
    int? maxBitrate,
  }) async {
    loads++;
    lastMaxBitrate = maxBitrate;
    progress?.call(0.5);
    if (fail) throw StateError('network down');
    final file = audioFile;
    await file.parent.create(recursive: true);
    await file.writeAsBytes(List.filled(64, 7));
    await File('${file.path}.done').writeAsString('64');
    await File('${file.path}.m3u8').writeAsString('#EXTM3U');
    progress?.call(1);
    return LoadedAudio(
      playbackInfo: AudioPlaybackInfo(bitrate: maxBitrate),
      file: file,
      source: TrackAudioFile(
        fileId: Uint8List(20),
        format: AudioFileFormat.aac48,
      ),
      durationMs: 123000,
      trackId: trackId,
      emeContent: EmeTrackContent(
        m4aPath: file.path,
        m3u8: '#EXTM3U',
        fileIdHex: fileId,
      ),
    );
  }

  @override
  Future<LoadedAudio> open(
    String trackIdOrUri, {
    void Function(double progress)? progress,
  }) => load(trackIdOrUri, progress: progress);

  @override
  Future<void> prefetch(String trackIdOrUri) async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory root;
  late FakeDownloadSource source;
  late File indexFile;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('nava-downloads-');
    source = FakeDownloadSource(root);
    indexFile = File(p.join(root.path, 'support', 'downloads.json'));
  });

  tearDown(() async {
    await root.delete(recursive: true);
  });

  TrackDownloadService service({int quality = 256000}) => TrackDownloadService(
    source: source,
    indexFile: indexFile,
    qualityBitrate: () => quality,
  );

  test('download pins the file and persists the record', () async {
    final downloads = service();
    await downloads.load();
    expect(downloads.stateOf(trackId), TrackDownloadState.none);

    expect(await downloads.download(sampleTrack()), true);
    expect(downloads.stateOf(trackId), TrackDownloadState.downloaded);
    expect(downloads.totalSizeBytes, 64);
    expect(PinnedAudio.isPinnedPath(source.audioFile.path), true);
    expect(
      PinnedAudio.findIn(source.audioFile.parent, trackId)?.fileIdHex,
      fileId,
    );

    // A fresh service reads the same list back from disk.
    final restored = service();
    await restored.load();
    expect(restored.isDownloaded(trackId), true);
    final record = restored.downloadOf(trackId)!;
    expect(record.name, 'Song');
    expect(record.artistNames, 'Artist');
    expect(record.albumName, 'Album');
    expect(record.coverUrl, 'https://example.test/cover.jpg');
    expect(record.fileIdHex, fileId);
    expect(record.toTrack().uri, 'spotify:track:$trackId');

    final decoded = jsonDecode(await indexFile.readAsString());
    expect(decoded['version'], 1);
    expect((decoded['downloads'] as List).length, 1);
  });

  test('download quality setting caps the download and its upgrade', () async {
    final standard = service(quality: 128000);
    await standard.load();
    expect(await standard.download(sampleTrack()), true);
    expect(source.lastMaxBitrate, 128000);
    expect(standard.downloadOf(trackId)!.bitrate, 128000);
    // Already at the chosen tier: no re-download.
    expect(await standard.download(sampleTrack()), true);
    expect(source.loads, 1);

    // Raising the setting upgrades the same download to 256k.
    final high = service(quality: 256000);
    await high.load();
    expect(await high.download(sampleTrack()), true);
    expect(source.lastMaxBitrate, 256000);
    expect(source.loads, 2);
    expect(high.downloadOf(trackId)!.bitrate, 256000);
  });

  test('remove deletes the record, the pin and the files', () async {
    final downloads = service();
    await downloads.load();
    await downloads.download(sampleTrack());

    await downloads.remove(trackId);
    expect(downloads.stateOf(trackId), TrackDownloadState.none);
    expect(await source.audioFile.exists(), false);
    expect(await File('${source.audioFile.path}.done').exists(), false);
    expect(await File('${source.audioFile.path}.m3u8').exists(), false);
    expect(PinnedAudio.isPinnedPath(source.audioFile.path), false);

    final restored = service();
    await restored.load();
    expect(restored.downloads, isEmpty);
  });

  test('a failed download lands in the error state and can retry', () async {
    final downloads = service();
    await downloads.load();
    source.fail = true;
    expect(await downloads.download(sampleTrack()), false);
    expect(downloads.stateOf(trackId), TrackDownloadState.error);
    expect(downloads.isDownloaded(trackId), false);

    source.fail = false;
    expect(await downloads.download(sampleTrack()), true);
    expect(downloads.stateOf(trackId), TrackDownloadState.downloaded);
  });

  test('records whose file vanished are dropped on load', () async {
    final downloads = service();
    await downloads.load();
    await downloads.download(sampleTrack());
    await source.audioFile.delete();

    final restored = service();
    await restored.load();
    expect(restored.downloads, isEmpty);
  });

  group('pinned files in the EME cache', () {
    late EmeTrackAudioSource eme;
    var networkCalls = 0;

    setUp(() {
      networkCalls = 0;
      eme = EmeTrackAudioSource(
        cacheDirectory: root.path,
        accessToken: () async => 'test',
        client: MockClient((request) async {
          networkCalls++;
          return http.Response('offline', 503);
        }),
      );
    });

    tearDown(() => eme.dispose());

    Future<File> seed(String name, int bytes, {bool pinned = false}) async {
      final file = File(p.join(root.path, 'eme_audio', name));
      await file.parent.create(recursive: true);
      await file.writeAsBytes(List.filled(bytes, 1));
      await File('${file.path}.done').writeAsString('$bytes');
      await File('${file.path}.m3u8').writeAsString('#EXTM3U');
      if (pinned) {
        await PinnedAudio.pin(file.path, trackId: trackId, durationMs: 1000);
      }
      return file;
    }

    test('trim, clear and size ignore pinned downloads', () async {
      final pinned = await seed('$fileId.m4a', 64, pinned: true);
      final cached = await seed(
        '2222222222222222222222222222222222222222.m4a',
        64,
      );
      eme.maxCacheBytes = 0;
      await eme.trimCache();
      expect(await pinned.exists(), true);
      expect(await File('${pinned.path}.done').exists(), true);
      expect(await cached.exists(), false);
      // Only disposable cache counts towards the reported cache size.
      expect(await eme.sizeBytes(), 0);

      final freed = await eme.clear();
      expect(freed, 0);
      expect(await pinned.exists(), true);
      expect(eme.isCacheFileInUse(pinned.path), true);
      expect(eme.isCacheFileInUse('${pinned.path}.m3u8'), true);
    });

    test('a downloaded track loads from disk without any network', () async {
      final pinned = await seed('$fileId.m4a', 64, pinned: true);
      final audio = await eme.load(trackId);
      expect(networkCalls, 0);
      expect(audio.file.path, pinned.path);
      expect(audio.emeContent?.fileIdHex, fileId);
      expect(audio.emeContent?.m3u8, '#EXTM3U');
      expect(audio.durationMs, 1000);
    });

    test('a downloaded plain file loads without any network', () async {
      final plain = File(p.join(root.path, 'playplay_audio', '$fileId.ogg'));
      await plain.parent.create(recursive: true);
      await plain.writeAsBytes(List.filled(32, 3));
      await PinnedAudio.pin(plain.path, trackId: trackId, durationMs: 2000);

      final audio = await eme.load(trackId);
      expect(networkCalls, 0);
      expect(audio.file.path, plain.path);
      expect(audio.emeContent, isNull);
      expect(audio.durationMs, 2000);
    });
  });

  test('pin markers resolve siblings and ignore corrupt markers', () async {
    final dir = Directory(p.join(root.path, 'eme_audio'));
    await dir.create(recursive: true);
    final audio = File(p.join(dir.path, '$fileId.m4a'));
    await audio.writeAsBytes([1, 2, 3]);
    await File('${audio.path}.done').writeAsString('3');
    await File('${audio.path}.pin').writeAsString('not json');

    expect(PinnedAudio.audioPathFor('${audio.path}.m3u8'), audio.path);
    expect(PinnedAudio.audioPathFor('${audio.path}.pin.part'), audio.path);
    expect(PinnedAudio.findIn(dir, trackId), isNull);
  });
}
