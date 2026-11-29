import 'package:filmexplore/core/constants/api_constants.dart';
import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:filmexplore/core/routes/app_navigation.dart';
import 'package:filmexplore/core/theme/app_colors.dart';
import 'package:filmexplore/core/widgets/app_network_image.dart';
import 'package:filmexplore/features/schedule/data/schedule_item.dart';
import 'package:flutter/material.dart';

/// Takvim satırı. Sola kaydırınca silinir.
class ScheduleTile extends StatelessWidget {
  const ScheduleTile({
    super.key,
    required this.item,
    required this.onToggleWatched,
    required this.onRemove,
  });

  final ScheduleItem item;
  final VoidCallback onToggleWatched;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final muted = context.colors.onSurfaceVariant;
    return Dismissible(
      key: ValueKey('schedule-${item.movie.id}'),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onRemove(),
      background: Container(
        alignment: AlignmentDirectional.centerEnd,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
        color: context.colors.error,
        child: const Icon(Icons.delete_outline_rounded, color: Colors.white),
      ),
      child: InkWell(
        onTap: () => context.openMovie(item.movie),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
          child: Row(
            children: [
              Opacity(
                opacity: item.watched ? 0.5 : 1,
                child: AppNetworkImage(
                  url: ImageUrls.poster(item.movie.posterPath, size: 'w154'),
                  width: 56,
                  height: 84,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.movie.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        decoration: item.watched ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Row(
                      children: [
                        Icon(Icons.schedule_rounded, size: 14, color: muted),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          context.formatDateTime(item.scheduledAt),
                          style: context.text.bodySmall?.copyWith(color: muted),
                        ),
                      ],
                    ),
                    if (item.watched)
                      Text(
                        l10n.watchedLabel,
                        style: context.text.labelSmall?.copyWith(
                          color: AppColors.success,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                  ],
                ),
              ),
              IconButton(
                tooltip: item.watched ? l10n.markUnwatched : l10n.markWatched,
                onPressed: onToggleWatched,
                icon: Icon(
                  item.watched ? Icons.check_circle_rounded : Icons.check_circle_outline_rounded,
                  color: item.watched ? AppColors.success : muted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
