import 'package:filmexplore/core/constants/ads_config.dart';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

/// Reklam yükleme ve gösterim mantığı.
///
/// [AdsConfig.enabled] false iken tüm metotlar hiçbir şey yapmaz.
class AdService {
  InterstitialAd? _interstitial;
  int _detailOpens = 0;
  bool _initialized = false;

  bool get isEnabled => AdsConfig.enabled && !kIsWeb;

  Future<void> init() async {
    if (!isEnabled || _initialized) return;
    await MobileAds.instance.initialize();
    _initialized = true;
    _loadInterstitial();
  }

  void _loadInterstitial() {
    InterstitialAd.load(
      adUnitId: AdsConfig.interstitialUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) => _interstitial = ad,
        onAdFailedToLoad: (error) {
          debugPrint('Interstitial failed: $error');
          _interstitial = null;
        },
      ),
    );
  }

  /// Detay sayfası her açıldığında çağrılır; belirli aralıklarla geçiş reklamı gösterir.
  void onDetailOpened() {
    if (!_initialized) return;
    _detailOpens++;
    if (_detailOpens < AdsConfig.interstitialEveryNDetailOpens) return;
    final ad = _interstitial;
    if (ad == null) return;
    _detailOpens = 0;
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _loadInterstitial();
      },
      onAdFailedToShowFullScreenContent: (ad, _) {
        ad.dispose();
        _loadInterstitial();
      },
    );
    ad.show();
    _interstitial = null;
  }

  /// Yeni bir banner oluşturur; reklamlar kapalıysa null döner.
  BannerAd? createBanner({required void Function() onLoaded}) {
    if (!_initialized) return null;
    return BannerAd(
      adUnitId: AdsConfig.bannerUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) => onLoaded(),
        onAdFailedToLoad: (ad, error) => ad.dispose(),
      ),
    )..load();
  }
}
