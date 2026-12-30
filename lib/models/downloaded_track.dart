import 'album.dart';
import 'artist.dart';
import 'image.dart';
import 'track.dart';

/// One track the user downloaded for offline use.
///
/// Persisted as JSON by the download service (in the app support directory,
/// next to the other local state). The audio itself stays in the audio
/// cache directory, pinned so cache maintenance never deletes it; this
/// record is the library entry (name, artists, cover) plus where the file
/// is and how big it is.
class DownloadedTrack {
  final String id;
  final String uri;
  final String name;

  /// Artist ids and names, in track order.
  final List<({String id, String name})> artists;
  final String albumId;
  final String albumName;
  final String coverUrl;
  final int durationMs;

  /// Absolute path of the downloaded audio file in the cache directory.
  final String filePath;

  /// The file id (hex) of the downloaded audio file.
  final String fileIdHex;
  final DateTime downloadedAt;

  /// Size of the audio file in bytes (what the library totals up).
  final int sizeBytes;

  /// Bitrate the file was downloaded at (bits per second), when known.
  /// Older records have none; they are treated as upgradable.
  final int? bitrate;

  const DownloadedTrack({
    required this.id,
    required this.uri,
    required this.name,
    required this.artists,
    required this.albumId,
    required this.albumName,
    required this.coverUrl,
    required this.durationMs,
    required this.filePath,
    required this.fileIdHex,
    required this.downloadedAt,
    required this.sizeBytes,
    this.bitrate,
  });

  factory DownloadedTrack.fromTrack(
    SpotifyTrack track, {
    required String filePath,
    required String fileIdHex,
    required int sizeBytes,
    required DateTime downloadedAt,
    int? bitrate,
  }) => DownloadedTrack(
    id: track.id,
    uri: track.uri.isNotEmpty ? track.uri : 'spotify:track:${track.id}',
    name: track.name,
    artists: [
      for (final artist in track.artists) (id: artist.id, name: artist.name),
    ],
    albumId: track.album?.id ?? '',
    albumName: track.album?.name ?? '',
    coverUrl: track.coverUrl,
    durationMs: track.durationMs,
    filePath: filePath,
    fileIdHex: fileIdHex,
    downloadedAt: downloadedAt,
    sizeBytes: sizeBytes,
    bitrate: bitrate,
  );

  String get artistNames => artists.map((a) => a.name).join(', ');

  /// Rebuilds a playable track for the normal playback path.
  SpotifyTrack toTrack() => SpotifyTrack(
    id: id,
    name: name,
    uri: uri,
    artists: [
      for (final artist in artists)
        SpotifyArtist(id: artist.id, name: artist.name),
    ],
    album: albumId.isEmpty && albumName.isEmpty && coverUrl.isEmpty
        ? null
        : SpotifyAlbum(
            id: albumId,
            name: albumName,
            images: coverUrl.isEmpty ? const [] : [SpotifyImage(url: coverUrl)],
          ),
    durationMs: durationMs,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'uri': uri,
    'name': name,
    'artists': [
      for (final artist in artists) {'id': artist.id, 'name': artist.name},
    ],
    'albumId': albumId,
    'albumName': albumName,
    'coverUrl': coverUrl,
    'durationMs': durationMs,
    'filePath': filePath,
    'fileIdHex': fileIdHex,
    'downloadedAt': downloadedAt.toUtc().toIso8601String(),
    'sizeBytes': sizeBytes,
    'bitrate': ?bitrate,
  };

  /// Lenient decoding: a record missing its identity or file is dropped
  /// (null) instead of failing the whole list.
  static DownloadedTrack? fromJson(Object? json) {
    if (json is! Map<String, dynamic>) return null;
    String str(String key) => json[key] is String ? json[key] as String : '';
    int integer(String key) =>
        json[key] is num ? (json[key] as num).toInt() : 0;
    final id = str('id');
    final filePath = str('filePath');
    if (id.isEmpty || filePath.isEmpty) return null;
    final artists = <({String id, String name})>[];
    final rawArtists = json['artists'];
    if (rawArtists is List) {
      for (final entry in rawArtists) {
        if (entry is Map<String, dynamic> && entry['name'] is String) {
          artists.add((
            id: entry['id'] is String ? entry['id'] as String : '',
            name: entry['name'] as String,
          ));
        }
      }
    }
    return DownloadedTrack(
      id: id,
      uri: str('uri').isNotEmpty ? str('uri') : 'spotify:track:$id',
      name: str('name'),
      artists: artists,
      albumId: str('albumId'),
      albumName: str('albumName'),
      coverUrl: str('coverUrl'),
      durationMs: integer('durationMs'),
      filePath: filePath,
      fileIdHex: str('fileIdHex'),
      downloadedAt:
          DateTime.tryParse(str('downloadedAt')) ??
          DateTime.fromMillisecondsSinceEpoch(0),
      sizeBytes: integer('sizeBytes'),
      bitrate: integer('bitrate') > 0 ? integer('bitrate') : null,
    );
  }
}
