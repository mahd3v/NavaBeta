import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

/// Persistent Widevine offline license for a downloaded (pinned) track.
///
/// A downloaded EME track is an encrypted fMP4 on disk; without an offline
/// license every start still asks Spotify for a streaming license, so a
/// rate limit (429) blocks even downloaded songs. When the download
/// finishes (and, for downloads made before this existed, after the first
/// successful play) the app asks the CDM for an offline license once and
/// stores the returned keySetId next to the audio file
/// (`<audio>.keyset`, base64). Playback then hands the keySetId to
/// ExoPlayer and needs no license request at all.
///
/// Spotify may refuse to issue a persistent license for a streaming
/// entitlement; then acquisition fails, a failure marker
/// (`<audio>.keyset-failed`, epoch milliseconds) keeps the app from asking
/// again for [failureRetryAfter], and playback keeps using the online
/// license exactly as before. A 429 is not a refusal of persistence, so it
/// never writes the marker: the next download/play tries again.
class OfflineLicense {
  OfflineLicense._();

  static const String keySetSuffix = '.keyset';
  static const String failureSuffix = '.keyset-failed';

  /// How long a refused offline-license request is left alone. The
  /// entitlement rarely changes; asking on every play would add a license
  /// request to every downloaded song, which is the opposite of the point.
  static const Duration failureRetryAfter = Duration(days: 7);

  static File keySetFile(String audioPath) => File('$audioPath$keySetSuffix');

  static File failureFile(String audioPath) => File('$audioPath$failureSuffix');

  /// The stored keySetId for [audioPath], or null when there is none (or it
  /// is unreadable, in which case online licensing takes over).
  static Uint8List? readKeySetId(String audioPath) {
    try {
      final file = keySetFile(audioPath);
      if (!file.existsSync()) return null;
      final bytes = base64Decode(file.readAsStringSync().trim());
      return bytes.isEmpty ? null : bytes;
    } catch (_) {
      return null;
    }
  }

  static Future<void> writeKeySetId(
    String audioPath,
    Uint8List keySetId,
  ) async {
    final file = keySetFile(audioPath);
    final part = File('${file.path}.part');
    await part.writeAsString(base64Encode(keySetId), flush: true);
    await part.rename(file.path);
    await clearFailure(audioPath);
  }

  static Future<void> deleteKeySetId(String audioPath) async {
    try {
      await keySetFile(audioPath).delete();
    } on FileSystemException {
      // Already gone.
    }
  }

  /// Whether acquiring an offline license should be attempted now: no
  /// keySetId stored yet and no recent refusal on record.
  static bool shouldAcquire(String audioPath, {DateTime? now}) {
    if (readKeySetId(audioPath) != null) return false;
    try {
      final file = failureFile(audioPath);
      if (!file.existsSync()) return true;
      final failedAt = int.tryParse(file.readAsStringSync().trim());
      if (failedAt == null) return true;
      final at = DateTime.fromMillisecondsSinceEpoch(failedAt);
      return (now ?? DateTime.now()).difference(at) >= failureRetryAfter;
    } catch (_) {
      return true;
    }
  }

  static Future<void> recordFailure(String audioPath, {DateTime? now}) async {
    try {
      await failureFile(audioPath).writeAsString(
        '${(now ?? DateTime.now()).millisecondsSinceEpoch}',
        flush: true,
      );
    } catch (_) {
      // A missing marker only costs one extra attempt later.
    }
  }

  static Future<void> clearFailure(String audioPath) async {
    try {
      await failureFile(audioPath).delete();
    } on FileSystemException {
      // Already gone.
    }
  }

  /// Whether [error] looks like rate limiting rather than a refusal to
  /// issue a persistent license. The native side surfaces the loopback
  /// proxy's status in its message (`HTTP 429`).
  static bool isThrottledError(Object error) =>
      error.toString().contains('429');

  /// The Widevine PSSH box from a sneaktables manifest's EXT-X-KEY line
  /// (a base64 data URI), or null when the manifest carries none.
  ///
  /// OfflineLicenseHelper needs the same init data the player would use;
  /// the manifest is the one place it is stored with the download.
  static Uint8List? widevinePsshFromManifest(String m3u8) {
    for (final line in m3u8.split('\n')) {
      if (!line.startsWith('#EXT-X-KEY:')) continue;
      final uri = RegExp(r'URI="([^"]*)"').firstMatch(line)?.group(1);
      if (uri == null || !uri.startsWith('data:')) continue;
      final comma = uri.indexOf(',');
      if (comma < 0) continue;
      final meta = uri.substring(5, comma).toLowerCase();
      final payload = uri.substring(comma + 1).trim();
      try {
        final bytes = meta.contains('base64')
            ? base64Decode(payload)
            : Uint8List.fromList(utf8.encode(Uri.decodeComponent(payload)));
        if (bytes.isNotEmpty) return bytes;
      } catch (_) {
        return null;
      }
    }
    return null;
  }
}
