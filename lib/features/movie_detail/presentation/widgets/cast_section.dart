import 'package:filmexplore/core/constants/api_constants.dart';
import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:filmexplore/core/routes/app_navigation.dart';
import 'package:filmexplore/core/widgets/app_network_image.dart';
import 'package:filmexplore/core/widgets/section_header.dart';
import 'package:filmexplore/features/movies/data/models/movie_detail.dart';
import 'package:flutter/material.dart';

/// Yatay oyuncu listesi; dokununca oyuncu sayfası açılır.
class CastSection extends StatelessWidget {
  const CastSection({super.key, required this.cast});

  final List<CastMember> cast;

  @override
  Widget build(BuildContext context) {
    if (cast.isEmpty) return const SizedBox.shrink();
    final items = cast.take(AppConstants.maxCast).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: context.l10n.cast),
        SizedBox(
          height: 150,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.md),
            itemBuilder: (_, index) => _CastAvatar(member: items[index]),
          ),
        ),
      ],
    );
  }
}

class _CastAvatar extends StatelessWidget {
  const _CastAvatar({required this.member});

  final CastMember member;

  @override
  Widget build(BuildContext context) {
    const size = AppSizes.castAvatar;
    return SizedBox(
      width: 84,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        onTap: () => context.openActor(member.id),
        child: Column(
          children: [
            AppNetworkImage(
              url: ImageUrls.profile(member.profilePath),
              width: size,
              height: size,
              borderRadius: BorderRadius.circular(size / 2),
              fallbackIcon: Icons.person_rounded,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              member.name,
              maxLines: 2,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: context.text.labelMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            Text(
              member.character,
              maxLines: 1,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: context.text.labelSmall?.copyWith(color: context.colors.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}
