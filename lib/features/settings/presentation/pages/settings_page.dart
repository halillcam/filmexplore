import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:filmexplore/core/routes/app_routes.dart';
import 'package:filmexplore/core/utils/link_opener.dart';
import 'package:filmexplore/features/onboarding/presentation/widgets/brand_logo.dart';
import 'package:filmexplore/features/schedule/presentation/cubit/schedule_cubit.dart';
import 'package:filmexplore/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:filmexplore/features/settings/presentation/cubit/settings_state.dart';
import 'package:filmexplore/features/settings/presentation/widgets/language_sheet.dart';
import 'package:filmexplore/features/settings/presentation/widgets/settings_group.dart';
import 'package:filmexplore/features/settings/presentation/widgets/theme_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  Future<void> _setNotifications(BuildContext context, bool enabled) async {
    final schedule = context.read<ScheduleCubit>();
    await context.read<SettingsCubit>().setNotificationsEnabled(enabled);
    await schedule.syncReminders(enabled: enabled);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false, title: Text(l10n.settingsTitle)),
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.only(bottom: AppSpacing.xxl),
            children: [
              SettingsGroup(
                title: l10n.sectionPreferences,
                children: [
                  ListTile(
                    leading: const Icon(Icons.language_rounded),
                    title: Text(l10n.settingsLanguage),
                    subtitle: Text('${state.language.flag}  ${state.language.nativeName}'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => showLanguageSheet(context),
                  ),
                  ListTile(
                    leading: const Icon(Icons.palette_outlined),
                    title: Text(l10n.settingsTheme),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.sm),
                      child: ThemeSelector(
                        value: state.themeMode,
                        onChanged: context.read<SettingsCubit>().setThemeMode,
                      ),
                    ),
                  ),
                  SwitchListTile(
                    secondary: const Icon(Icons.notifications_outlined),
                    title: Text(l10n.settingsNotifications),
                    subtitle: Text(l10n.settingsNotificationsSubtitle),
                    value: state.notificationsEnabled,
                    onChanged: (v) => _setNotifications(context, v),
                  ),
                  ListTile(
                    leading: const Icon(Icons.local_movies_outlined),
                    title: Text(l10n.settingsGenres),
                    subtitle: Text(l10n.genresSelectedCount(state.selectedGenreIds.length)),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.of(context).pushNamed(
                      AppRoutes.genreSelection,
                      arguments: GenreSelectionMode.edit,
                    ),
                  ),
                ],
              ),
              SettingsGroup(
                title: l10n.sectionSupport,
                children: [
                  ListTile(
                    leading: const Icon(Icons.auto_stories_outlined),
                    title: Text(l10n.settingsGuide),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.of(context)
                        .pushNamed(AppRoutes.onboarding, arguments: OnboardingMode.replay),
                  ),
                  ListTile(
                    leading: const Icon(Icons.help_outline_rounded),
                    title: Text(l10n.settingsFaq),
                    trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                    onTap: () => openExternalLink(context, AppConstants.faqUrl),
                  ),
                  ListTile(
                    leading: const Icon(Icons.privacy_tip_outlined),
                    title: Text(l10n.settingsPrivacy),
                    trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                    onTap: () => openExternalLink(context, AppConstants.privacyPolicyUrl),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              const BrandLogo(size: 22),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Text(
                  l10n.aboutDescription,
                  textAlign: TextAlign.center,
                  style: context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
