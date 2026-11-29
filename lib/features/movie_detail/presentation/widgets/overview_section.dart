import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:filmexplore/core/widgets/expandable_text.dart';
import 'package:filmexplore/core/widgets/section_header.dart';
import 'package:flutter/material.dart';

class OverviewSection extends StatelessWidget {
  const OverviewSection({super.key, required this.overview, this.tagline = ''});

  final String overview;
  final String tagline;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: context.l10n.overview),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (tagline.isNotEmpty) ...[
                Text(
                  tagline,
                  style: context.text.bodyMedium?.copyWith(
                    fontStyle: FontStyle.italic,
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
              ExpandableText(
                overview.isEmpty ? context.l10n.noOverview : overview,
                maxLines: 5,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
