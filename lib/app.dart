import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/core/constants/app_languages.dart';
import 'package:filmexplore/core/di/injection.dart';
import 'package:filmexplore/core/routes/app_router.dart';
import 'package:filmexplore/core/theme/app_theme.dart';
import 'package:filmexplore/features/schedule/presentation/cubit/schedule_cubit.dart';
import 'package:filmexplore/features/settings/data/settings_repository.dart';
import 'package:filmexplore/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:filmexplore/features/settings/presentation/cubit/settings_state.dart';
import 'package:filmexplore/features/watchlist/presentation/cubit/watchlist_cubit.dart';
import 'package:filmexplore/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Kök widget: uygulama genelindeki cubit'ler, tema, dil ve rotalar.
class FilmexploreApp extends StatelessWidget {
  const FilmexploreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => SettingsCubit(sl(), sl())),
        BlocProvider(create: (_) => WatchlistCubit(sl())),
        BlocProvider(create: (_) => ScheduleCubit(sl(), sl())),
      ],
      child: BlocBuilder<SettingsCubit, SettingsState>(
        buildWhen: (a, b) => a.language.code != b.language.code || a.themeMode != b.themeMode,
        builder: (context, settings) => MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: settings.themeMode,
          locale: settings.language.locale,
          supportedLocales: AppLanguages.locales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          initialRoute: AppRouter.initialRoute(sl<SettingsRepository>()),
          // Varsayılan davranış '/language' için alttaki '/' rotasını da
          // oluşturur; yalnızca istenen rota yığına konur.
          onGenerateInitialRoutes: (name) =>
              [AppRouter.onGenerateRoute(RouteSettings(name: name))],
          onGenerateRoute: AppRouter.onGenerateRoute,
        ),
      ),
    );
  }
}
