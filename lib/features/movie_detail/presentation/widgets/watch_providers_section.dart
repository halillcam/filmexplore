import 'package:filmexplore/core/constants/api_constants.dart';
import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:filmexplore/core/utils/link_opener.dart';
import 'package:filmexplore/core/widgets/app_network_image.dart';
import 'package:filmexplore/core/widgets/section_header.dart';
import 'package:filmexplore/features/movies/data/models/movie_detail.dart';
import 'package:flutter/material.dart';

/// Abonelik / kiralama / satın alma platformları ve JustWatch bağlantısı.
class WatchProvidersSection extends StatelessWidget {
  const WatchProvidersSection({super.key, required this.providers});

  final WatchProviders providers;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final link = providers.link;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: l10n.watchOnTitle),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ProviderRow(label: l10n.providerStream, providers: providers.stream),
              _ProviderRow(label: l10n.providerRent, providers: providers.rent),
              _ProviderRow(label: l10n.providerBuy, providers: providers.buy),
              if (link != null)
                TextButton.icon(
                  onPressed: () => openExternalLink(context, link),
                  icon: const Icon(Icons.open_in_new_rounded, size: 18),
                  label: Text(l10n.viewAllOptions),
                ),
              Text(
                l10n.justWatchAttribution,
                style: context.text.labelSmall?.copyWith(color: context.colors.onSurfaceVariant),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProviderRow extends StatelessWidget {
  const _ProviderRow({required this.label, required this.providers});

  final String label;
  final List<WatchProvider> providers;

  @override
  Widget build(BuildContext context) {
    if (providers.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: context.text.labelLarge?.copyWith(color: context.colors.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final p in providers)
                Tooltip(
                  message: p.name,
                  child: AppNetworkImage(
                    url: ImageUrls.logo(p.logoPath),
                    width: 46,
                    height: 46,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    fallbackIcon: Icons.live_tv_rounded,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
