import 'package:filmexplore/app.dart';
import 'package:filmexplore/core/constants/api_constants.dart';
import 'package:filmexplore/core/di/injection.dart';
import 'package:filmexplore/core/services/ad_service.dart';
import 'package:filmexplore/core/services/notification_service.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (!ApiConstants.hasApiKey) {
    runApp(const _MissingApiKeyApp());
    return;
  }

  await configureDependencies();
  await sl<NotificationService>().init();
  runApp(const FilmexploreApp());

  // Reklam SDK'sı ilk kareyi geciktirmesin diye açılıştan sonra başlatılır.
  sl<AdService>().init();
}

/// Derleme `--dart-define-from-file=env/env.json` olmadan yapıldıysa gösterilir.
class _MissingApiKeyApp extends StatelessWidget {
  const _MissingApiKeyApp();

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'TMDB_API_KEY eksik.\n\n'
              'env/env.example.json dosyasını env/env.json olarak kopyalayın ve '
              'uygulamayı şu şekilde çalıştırın:\n\n'
              'flutter run --dart-define-from-file=env/env.json',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
