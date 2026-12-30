import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/byte_size.dart';
import '../../../l10n/l10n.dart';
import '../../../models/playback_context.dart';
import '../../../providers/playback_provider.dart';
import '../../../services/downloads/track_download_service.dart';
import '../../../theme/flutify_tokens.dart';
import '../../../theme/md3e_shapes.dart';
import '../../widgets/cover_image.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/toast/app_toast.dart';

/// The downloads section: its own page, separate from the rest of the
/// library (playlists / artists / albums).
///
/// Lists every downloaded track with its cover and size, the total size on
/// top; tapping a track plays it with the whole list as the queue, and the
/// trailing button removes the download.
class DownloadsScreen extends StatelessWidget {
  const DownloadsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final downloads = context.watch<TrackDownloadService?>();
    final tracks = downloads?.downloads ?? const [];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.downloadsTitle)),
      body: SafeArea(
        bottom: false,
        child: tracks.isEmpty
            ? SingleChildScrollView(
                padding: const EdgeInsets.only(top: 40, bottom: 120),
                child: EmptyState(
                  icon: Icons.download_outlined,
                  title: l10n.downloadsEmptyTitle,
                  message: l10n.downloadsEmptyMessage,
                ),
              )
            : ListView.builder(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.only(
                  bottom: MediaQuery.paddingOf(context).bottom + 32,
                ),
                itemCount: tracks.length + 1,
                itemBuilder: (context, i) {
                  if (i == 0) {
                    return Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                      child: Text(
                        '${l10n.songCount(tracks.length)} · '
                        '${l10n.downloadsTotalSize(ByteSize.format(downloads!.totalSizeBytes))}',
                        style: TextStyle(
                          color: colorScheme.onSurfaceVariant,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }
                  final track = tracks[i - 1];
                  return ListTile(
                    key: ValueKey('download-${track.id}'),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 4.0,
                    ),
                    leading: CoverImage(
                      url: track.coverUrl,
                      size: 56,
                      borderRadius: context.tokens.radius(
                        MD3EShapes.radiusSmall,
                      ),
                    ),
                    title: Text(
                      track.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      [
                        if (track.artistNames.isNotEmpty) track.artistNames,
                        if ((track.bitrate ?? 0) > 0)
                          '${(track.bitrate! / 1000).round()} kbps',
                        ByteSize.format(track.sizeBytes),
                      ].join(' · '),
                      style: TextStyle(
                        color: colorScheme.onSurfaceVariant,
                        fontSize: 13,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline_rounded),
                      tooltip: l10n.downloadRemove,
                      onPressed: () async {
                        await downloads!.remove(track.id);
                        if (context.mounted) {
                          AppToast.show(
                            context,
                            l10n.toastDownloadRemoved,
                            icon: Icons.delete_outline_rounded,
                            tone: ToastTone.success,
                          );
                        }
                      },
                    ),
                    onTap: () {
                      final queue = [for (final t in tracks) t.toTrack()];
                      context.read<PlaybackProvider>().playTrack(
                        queue[i - 1],
                        contextQueue: queue,
                        context: PlaybackContext.collection(
                          l10n.downloadsTitle,
                        ),
                      );
                    },
                  );
                },
              ),
      ),
    );
  }
}
