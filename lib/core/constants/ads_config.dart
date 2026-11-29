import 'package:flutter/foundation.dart';

/// AdMob yapılandırması.
///
/// [enabled] false iken reklam SDK'sı hiç başlatılmaz ve hiçbir reklam
/// yüklenmez.
///
/// Debug derlemelerde ([useTestIds]) her zaman Google'ın test reklamları
/// gösterilir; emülatörde gerçek reklama tıklanıp hesabın askıya alınma riski
/// yoktur. Gerçek reklamlar yalnızca release derlemede yüklenir.
abstract final class AdsConfig {
  static const bool enabled = true;

  /// Debug derlemelerde her zaman Google'ın test reklam kimlikleri kullanılır.
  static bool get useTestIds => kDebugMode;

  static const int interstitialEveryNDetailOpens = 5;

  static const String _bannerProd = 'ca-app-pub-9006108111281385/2638470651';
  static const String _interstitialProd = 'ca-app-pub-9006108111281385/3672528332';
  static const String _bannerTest = 'ca-app-pub-3940256099942544/9214589741';
  static const String _interstitialTest = 'ca-app-pub-3940256099942544/1033173712';

  static String get bannerUnitId => useTestIds ? _bannerTest : _bannerProd;
  static String get interstitialUnitId =>
      useTestIds ? _interstitialTest : _interstitialProd;
}
