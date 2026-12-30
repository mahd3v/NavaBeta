/// Audio quality tier chosen in Settings for playback and for downloads.
///
/// Spotify's MP4/AAC tiers are 128k and 256k; 256k is the Premium
/// web-player tier, so a free account may have its license refused there
/// and playback then falls back to 128k automatically.
enum AudioQuality {
  standard(128000),
  high(256000);

  const AudioQuality(this.bitrate);

  /// Highest bitrate (bits per second) this tier may select.
  final int bitrate;
}
