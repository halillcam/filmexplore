import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/core/constants/app_languages.dart';
import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:filmexplore/core/routes/app_routes.dart';
import 'package:filmexplore/features/onboarding/presentation/widgets/brand_logo.dart';
import 'package:filmexplore/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:filmexplore/features/settings/presentation/cubit/settings_state.dart';
import 'package:filmexplore/features/settings/presentation/widgets/language_option_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// İlk kurulum: dil seçimi. Seçim anında arayüz dili değişir.
class LanguagePage extends StatelessWidget {
  const LanguagePage({super.key});

  Future<void> _continue(BuildContext context) async {
    final cubit = context.read<SettingsCubit>();
    await cubit.setLanguage(cubit.state.language);
    if (context.mounted) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.onboarding);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppSpacing.xxl),
              const BrandLogo(),
              const SizedBox(height: AppSpacing.xl),
              Text(
                context.l10n.chooseLanguageTitle,
                textAlign: TextAlign.center,
                style: context.text.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                context.l10n.chooseLanguageSubtitle,
                textAlign: TextAlign.center,
                style: context.text.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant),
              ),
              const SizedBox(height: AppSpacing.xl),
              Expanded(
                child: BlocSelector<SettingsCubit, SettingsState, AppLanguage>(
                  selector: (state) => state.language,
                  builder: (context, current) => ListView.separated(
                    itemCount: AppLanguages.all.length,
                    separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
                    itemBuilder: (context, index) {
                      final language = AppLanguages.all[index];
                      return LanguageOptionTile(
                        language: language,
                        selected: language.code == current.code,
                        onTap: () => context.read<SettingsCubit>().setLanguage(language),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              FilledButton(
                onPressed: () => _continue(context),
                child: Text(context.l10n.continueButton),
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }
}
