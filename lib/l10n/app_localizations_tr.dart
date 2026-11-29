// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get navHome => 'Keşfet';

  @override
  String get navSearch => 'Ara';

  @override
  String get navWatchlist => 'Listem';

  @override
  String get navCalendar => 'Takvim';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get chooseLanguageTitle => 'Dilini seç';

  @override
  String get chooseLanguageSubtitle => 'Uygulamayı tercih ettiğin dilde kullan';

  @override
  String get continueButton => 'Devam et';

  @override
  String get onboardingExploreTitle => 'Filmleri keşfet';

  @override
  String get onboardingExploreDesc =>
      'Trend, vizyondaki ve yakında çıkacak binlerce filme tek yerden göz at.';

  @override
  String get onboardingScheduleTitle => 'İzleme planı yap';

  @override
  String get onboardingScheduleDesc =>
      'Filmi takvime ekle, belirlediğin saatte hatırlatma al.';

  @override
  String get onboardingActorsTitle => 'Oyuncuları tanı';

  @override
  String get onboardingActorsDesc =>
      'Biyografileri oku, sevdiğin oyuncuların diğer filmlerini keşfet.';

  @override
  String get onboardingWatchTitle => 'Nerede izleyeceğini bul';

  @override
  String get onboardingWatchDesc =>
      'Fragmanları izle, filmin hangi platformda olduğunu gör.';

  @override
  String get skip => 'Atla';

  @override
  String get next => 'İleri';

  @override
  String get getStarted => 'Başlayalım';

  @override
  String get genresTitle => 'Neleri seversin?';

  @override
  String get genresSubtitle => 'Sana özel öneriler için en az bir tür seç.';

  @override
  String genresSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tür seçildi',
      zero: 'Hiç tür seçilmedi',
    );
    return '$_temp0';
  }

  @override
  String get save => 'Kaydet';

  @override
  String get homeHeadline => 'Bugün ne izlesek?';

  @override
  String get sectionTrending => 'Bugün trend';

  @override
  String get sectionForYou => 'Sana özel';

  @override
  String get sectionNowPlaying => 'Vizyonda';

  @override
  String get sectionUpcoming => 'Yakında';

  @override
  String get sectionTopRated => 'En yüksek puanlılar';

  @override
  String get searchHint => 'Film ara';

  @override
  String get searchIdleTitle => 'Ne izlemek istersin?';

  @override
  String get searchIdleSubtitle => 'Film adını yazmaya başla';

  @override
  String get searchNoResultsTitle => 'Sonuç bulunamadı';

  @override
  String get searchNoResultsSubtitle => 'Farklı bir arama terimi dene';

  @override
  String get errorTitle => 'Bir şeyler ters gitti';

  @override
  String get errorConnection => 'İnternet bağlantını kontrol edip tekrar dene.';

  @override
  String get retry => 'Tekrar dene';

  @override
  String get overview => 'Özet';

  @override
  String get noOverview => 'Bu film için özet bulunmuyor.';

  @override
  String get cast => 'Oyuncular';

  @override
  String get watchOnTitle => 'Nerede izlenir';

  @override
  String get providerStream => 'Abonelik';

  @override
  String get providerRent => 'Kirala';

  @override
  String get providerBuy => 'Satın al';

  @override
  String get justWatchAttribution =>
      'İzleme platformu verileri JustWatch tarafından sağlanır.';

  @override
  String get viewAllOptions => 'Tüm seçenekleri gör';

  @override
  String get watchTrailer => 'Fragmanı izle';

  @override
  String get addToCalendar => 'Takvime ekle';

  @override
  String get inCalendar => 'Takvimde';

  @override
  String get addToWatchlist => 'Listeme ekle';

  @override
  String get inWatchlist => 'Listemde';

  @override
  String get addedToWatchlist => 'Listene eklendi';

  @override
  String get removedFromWatchlist => 'Listenden çıkarıldı';

  @override
  String runtimeMinutes(int minutes) {
    return '$minutes dk';
  }

  @override
  String get reminderTitle => '🎬 Film zamanı';

  @override
  String reminderBody(String title) {
    return '\"$title\" filmini izleme zamanı geldi!';
  }

  @override
  String scheduledSuccess(String title, String date) {
    return '$title takvime eklendi: $date';
  }

  @override
  String get notificationPermissionDenied =>
      'Hatırlatma için bildirim izni gerekiyor. Film yine de takvime eklendi.';

  @override
  String get calendarTitle => 'Takvim';

  @override
  String get calendarEmptyTitle => 'Takvimin boş';

  @override
  String get calendarEmptySubtitle =>
      'Bir filmin detayından takvime ekleyerek izleme planı oluştur.';

  @override
  String get calendarUpcoming => 'Yaklaşan';

  @override
  String get calendarPast => 'Geçmiş';

  @override
  String get markWatched => 'İzlendi olarak işaretle';

  @override
  String get markUnwatched => 'İzlenmedi olarak işaretle';

  @override
  String get watchedLabel => 'İzlendi';

  @override
  String get removedFromCalendar => 'Takvimden kaldırıldı';

  @override
  String get undo => 'Geri al';

  @override
  String get clearAll => 'Tümünü temizle';

  @override
  String get clearAllConfirmTitle => 'Takvim temizlensin mi?';

  @override
  String get clearAllConfirmMessage =>
      'Takvimdeki tüm filmler ve hatırlatmalar silinecek. Bu işlem geri alınamaz.';

  @override
  String get cancel => 'Vazgeç';

  @override
  String get confirmClear => 'Temizle';

  @override
  String get watchlistTitle => 'Listem';

  @override
  String get watchlistEmptyTitle => 'Listen boş';

  @override
  String get watchlistEmptySubtitle =>
      'Beğendiğin filmleri yer imi simgesiyle buraya ekle.';

  @override
  String get biography => 'Biyografi';

  @override
  String get noBiography => 'Biyografi bilgisi bulunmuyor.';

  @override
  String get born => 'Doğum tarihi';

  @override
  String get birthPlace => 'Doğum yeri';

  @override
  String get knownFor => 'Bilinen alan';

  @override
  String get filmography => 'Filmografi';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get sectionPreferences => 'Tercihler';

  @override
  String get sectionSupport => 'Destek';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeDark => 'Koyu';

  @override
  String get themeLight => 'Açık';

  @override
  String get settingsNotifications => 'Bildirimler';

  @override
  String get settingsNotificationsSubtitle => 'İzleme hatırlatmalarını al';

  @override
  String get settingsGenres => 'Favori türler';

  @override
  String get settingsGuide => 'Uygulama rehberi';

  @override
  String get settingsPrivacy => 'Gizlilik politikası';

  @override
  String get settingsFaq => 'Sık sorulan sorular';

  @override
  String get aboutDescription =>
      'Filmexplore, sinemaseverler için modern bir film keşif uygulamasıdır.';

  @override
  String get couldNotOpenLink => 'Bağlantı açılamadı';

  @override
  String department(String department) {
    String _temp0 = intl.Intl.selectLogic(department, {
      'Acting': 'Oyunculuk',
      'Directing': 'Yönetmenlik',
      'Writing': 'Senaryo',
      'Production': 'Yapımcılık',
      'Sound': 'Ses',
      'Camera': 'Kamera',
      'Editing': 'Kurgu',
      'Crew': 'Ekip',
      'Art': 'Sanat',
      'other': '$department',
    });
    return '$_temp0';
  }
}
