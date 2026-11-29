import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/core/constants/app_languages.dart';
import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:filmexplore/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:filmexplore/features/settings/presentation/widgets/language_option_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Ayarlardan dil değiştirme alt sayfası.
Future<void> showLanguageSheet(BuildContext context) {
  final cubit = context.read<SettingsCubit>();
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (sheetContext) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              sheetContext.l10n.chooseLanguageTitle,
              style: sheetContext.text.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.lg),
            for (final language in AppLanguages.all) ...[
              LanguageOptionTile(
                language: language,
                selected: language.code == cubit.state.language.code,
                onTap: () {
                  cubit.setLanguage(language);
                  Navigator.of(sheetContext).pop();
                },
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
          ],
        ),
      ),
    ),
  );
}
