import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/core/constants/app_languages.dart';
import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

/// Dil seçim listesindeki tek satır. İlk kurulumda ve ayarlarda kullanılır.
class LanguageOptionTile extends StatelessWidget {
  const LanguageOptionTile({
    super.key,
    required this.language,
    required this.selected,
    required this.onTap,
  });

  final AppLanguage language;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      decoration: BoxDecoration(
        color: selected
            ? colors.primary.withValues(alpha: 0.14)
            : colors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(
          color: selected ? colors.primary : Colors.transparent,
          width: 1.5,
        ),
      ),
      // ListTile mürekkep efekti ve renkleri için kendi Material katmanı gerekir.
      child: Material(
        type: MaterialType.transparency,
        child: ListTile(
          onTap: onTap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          ),
          leading: Text(language.flag, style: const TextStyle(fontSize: 26)),
          title: Text(
            language.nativeName,
            style: context.text.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          trailing: selected
              ? Icon(Icons.check_circle_rounded, color: colors.primary)
              : Icon(Icons.circle_outlined, color: colors.outline),
        ),
      ),
    );
  }
}
