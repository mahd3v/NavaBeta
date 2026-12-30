import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutify_app/services/eme/offline_license.dart';
import 'package:flutify_app/services/protocol/pinned_audio.dart';

void main() {
  group('OfflineLicense PSSH extraction', () {
    test('reads the base64 data URI from EXT-X-KEY', () {
      final pssh = [0, 0, 0, 32, 112, 115, 115, 104, 1, 2, 3];
      final manifest =
          '#EXTM3U\n'
          '#EXT-X-KEY:METHOD=SAMPLE-AES,URI="data:text/plain;base64,${base64Encode(pssh)}",KEYFORMAT="urn:uuid:edef8ba9-79d6-4ace-a3c8-27dcd51d21ed"\n'
          '#EXT-X-MAP:URI="https://example.com/a.m4a",BYTERANGE="100@0"\n';
      expect(OfflineLicense.widevinePsshFromManifest(manifest), pssh);
    });

    test('returns null without a data URI key', () {
      expect(
        OfflineLicense.widevinePsshFromManifest(
          '#EXTM3U\n#EXT-X-KEY:METHOD=NONE\n',
        ),
        isNull,
      );
      expect(OfflineLicense.widevinePsshFromManifest('#EXTM3U\n'), isNull);
    });
  });

  group('OfflineLicense keySetId storage', () {
    late Directory dir;
    late String audioPath;

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('offline_license_test');
      audioPath = '${dir.path}/abc123.m4a';
      await File(audioPath).writeAsBytes([1, 2, 3]);
    });

    tearDown(() async {
      await dir.delete(recursive: true);
    });

    test('round-trips the keySetId next to the audio file', () async {
      expect(OfflineLicense.readKeySetId(audioPath), isNull);
      expect(OfflineLicense.shouldAcquire(audioPath), isTrue);
      await OfflineLicense.writeKeySetId(
        audioPath,
        Uint8List.fromList([9, 8, 7]),
      );
      expect(OfflineLicense.readKeySetId(audioPath), [9, 8, 7]);
      expect(OfflineLicense.shouldAcquire(audioPath), isFalse);
      await OfflineLicense.deleteKeySetId(audioPath);
      expect(OfflineLicense.readKeySetId(audioPath), isNull);
    });

    test('a refusal is remembered for a week, then retried', () async {
      final now = DateTime(2026, 12, 30);
      await OfflineLicense.recordFailure(audioPath, now: now);
      expect(OfflineLicense.shouldAcquire(audioPath, now: now), isFalse);
      expect(
        OfflineLicense.shouldAcquire(
          audioPath,
          now: now.add(const Duration(days: 6)),
        ),
        isFalse,
      );
      expect(
        OfflineLicense.shouldAcquire(
          audioPath,
          now: now.add(const Duration(days: 7)),
        ),
        isTrue,
      );
    });

    test('429 is throttling, not a refusal', () {
      expect(
        OfflineLicense.isThrottledError(Exception('DRM proxy HTTP 429')),
        isTrue,
      );
      expect(
        OfflineLicense.isThrottledError(Exception('DRM proxy HTTP 500')),
        isFalse,
      );
    });

    test('keyset files belong to the pinned audio file', () {
      expect(PinnedAudio.audioPathFor('$audioPath.keyset'), audioPath);
      expect(PinnedAudio.audioPathFor('$audioPath.keyset-failed'), audioPath);
    });
  });
}
