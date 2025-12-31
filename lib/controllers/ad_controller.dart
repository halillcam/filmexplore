import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdController extends GetxController {
  InterstitialAd? _interstitialAd;
  BannerAd? _bannerAd;
  final RxBool isAdLoaded = false.obs;
  final RxBool isAdLoading = false.obs;
  final RxBool isBannerLoaded = false.obs;

  // Detay sayfası ziyaret sayacı
  final RxInt detailPageVisitCount = 0.obs;
  static const int showAdAfterVisits = 5; // 5 tıklamada bir reklam göster

  // Film takvime ekleme sayacı
  final RxInt addedMoviesCount = 0.obs;
  static const int showAdAfterMovieAdds = 2; // 2 film eklendikten sonra reklam göster

  // AdMob Geçiş Reklamı ID'si
  // Production ID (gerçek reklam)
  // ignore: unused_field
  static const String _interstitialAdUnitId = 'ca-app-pub-9006108111281385/3672528332';

  // Banner Reklamı ID'si
  // ignore: unused_field
  static const String _bannerAdUnitId = 'ca-app-pub-9006108111281385/2638470651';

  // Test ID'si (test için kullan)
  // ignore: unused_field
  static const String _testInterstitialAdUnitId =
      'ca-app-pub-3940256099942544/1033173712'; // Android test ID
  // ignore: unused_field
  static const String _testBannerAdUnitId =
      'ca-app-pub-3940256099942544/9214589741'; // Android banner test ID

  // Kullanılacak ID (test veya production)
  // Test için: _testInterstitialAdUnitId / _testBannerAdUnitId
  // Production için: _interstitialAdUnitId / _bannerAdUnitId
  static const String _adUnitId = _interstitialAdUnitId; // PRODUCTION ID
  static const String _bannerUnitId = _bannerAdUnitId; // PRODUCTION ID

  @override
  void onInit() {
    super.onInit();
    _initializeAds();
  }

  Future<void> _initializeAds() async {
    await MobileAds.instance.initialize();
    loadInterstitialAd();
    loadBannerAd();
  }

  // Detay sayfası ziyaret sayacını artır ve gerekirse reklam göster
  void incrementDetailPageVisit() {
    detailPageVisitCount.value++;

    if (detailPageVisitCount.value >= showAdAfterVisits) {
      showInterstitialAd();
      detailPageVisitCount.value = 0; // Sayacı sıfırla
    }
  }

  // Film ekleme sayacını artır ve gerekirse reklam göster
  void incrementAddedMoviesCount() {
    addedMoviesCount.value++;

    if (addedMoviesCount.value >= showAdAfterMovieAdds) {
      showInterstitialAd();
      addedMoviesCount.value = 0; // Sayacı sıfırla
    }
  }

  // Banner reklamını yükle
  void loadBannerAd() {
    _bannerAd = BannerAd(
      adUnitId: _bannerUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          isBannerLoaded.value = true;
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          isBannerLoaded.value = false;
          // 30 saniye sonra tekrar dene
          Future.delayed(const Duration(seconds: 30), () {
            loadBannerAd();
          });
        },
      ),
    )..load();
  }

  // Banner reklamını al
  BannerAd? get bannerAd => _bannerAd;

  void loadInterstitialAd() {
    if (isAdLoading.value || isAdLoaded.value) {
      return;
    }

    isAdLoading.value = true;

    InterstitialAd.load(
      adUnitId: _adUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          isAdLoaded.value = true;
          isAdLoading.value = false;

          _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              ad.dispose();
              _interstitialAd = null;
              isAdLoaded.value = false;
              // Reklam kapandığında yeni reklam yükle
              loadInterstitialAd();
            },
            onAdFailedToShowFullScreenContent: (ad, error) {
              ad.dispose();
              _interstitialAd = null;
              isAdLoaded.value = false;
              // Hata durumunda tekrar yükle
              loadInterstitialAd();
            },
          );
        },
        onAdFailedToLoad: (error) {
          isAdLoading.value = false;
          isAdLoaded.value = false;
          // 30 saniye sonra tekrar dene
          Future.delayed(const Duration(seconds: 30), () {
            loadInterstitialAd();
          });
        },
      ),
    );
  }

  Future<void> showInterstitialAd({Function? onAdDismissed}) async {
    if (_interstitialAd != null && isAdLoaded.value) {
      // Callback'i kaydet
      if (onAdDismissed != null) {
        _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
          onAdDismissedFullScreenContent: (ad) {
            ad.dispose();
            _interstitialAd = null;
            isAdLoaded.value = false;
            onAdDismissed();
            loadInterstitialAd();
          },
          onAdFailedToShowFullScreenContent: (ad, error) {
            ad.dispose();
            _interstitialAd = null;
            isAdLoaded.value = false;
            onAdDismissed();
            loadInterstitialAd();
          },
        );
      }

      await _interstitialAd!.show();
    } else {
      // Reklam yüklü değilse callback'i hemen çağır
      if (onAdDismissed != null) {
        onAdDismissed();
      }
      // Reklam yükle
      if (!isAdLoading.value) {
        loadInterstitialAd();
      }
    }
  }

  @override
  void onClose() {
    _interstitialAd?.dispose();
    _bannerAd?.dispose();
    super.onClose();
  }
}
