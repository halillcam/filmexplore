import 'package:filmexplore/core/constants/api_constants.dart';
import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:filmexplore/core/widgets/app_network_image.dart';
import 'package:filmexplore/features/movies/data/models/person.dart';
import 'package:flutter/material.dart';

/// Profil fotoğrafı, ad ve kısa bilgiler.
class ActorHeader extends StatelessWidget {
  const ActorHeader({super.key, required this.person});

  final Person person;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppNetworkImage(
            url: ImageUrls.profile(person.profilePath, size: 'h632'),
            width: 120,
            height: 170,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            fallbackIcon: Icons.person_rounded,
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  person.name,
                  style: context.text.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: AppSpacing.md),
                if (person.knownFor != null) _InfoLine(label: l10n.knownFor, value: l10n.department(person.knownFor!)),
                if (person.birthday != null)
                  _InfoLine(label: l10n.born, value: context.formatDate(person.birthday!)),
                if (person.placeOfBirth != null)
                  _InfoLine(label: l10n.birthPlace, value: person.placeOfBirth!),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  const _InfoLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: context.text.labelSmall?.copyWith(color: context.colors.onSurfaceVariant),
          ),
          Text(value, style: context.text.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
