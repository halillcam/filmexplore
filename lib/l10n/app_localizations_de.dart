// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get navHome => 'Entdecken';

  @override
  String get navSearch => 'Suche';

  @override
  String get navWatchlist => 'Meine Liste';

  @override
  String get navCalendar => 'Kalender';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get chooseLanguageTitle => 'Wähle deine Sprache';

  @override
  String get chooseLanguageSubtitle =>
      'Nutze die App in deiner bevorzugten Sprache';

  @override
  String get continueButton => 'Weiter';

  @override
  String get onboardingExploreTitle => 'Filme entdecken';

  @override
  String get onboardingExploreDesc =>
      'Durchstöbere Tausende angesagte, aktuelle und kommende Filme an einem Ort.';

  @override
  String get onboardingScheduleTitle => 'Plane deinen Filmabend';

  @override
  String get onboardingScheduleDesc =>
      'Füge einen Film zum Kalender hinzu und werde zur gewählten Zeit erinnert.';

  @override
  String get onboardingActorsTitle => 'Lerne die Besetzung kennen';

  @override
  String get onboardingActorsDesc =>
      'Lies Biografien und entdecke weitere Filme deiner Lieblingsschauspieler.';

  @override
  String get onboardingWatchTitle => 'Finde heraus, wo du ihn siehst';

  @override
  String get onboardingWatchDesc =>
      'Sieh dir Trailer an und erfahre, auf welchen Plattformen der Film läuft.';

  @override
  String get skip => 'Überspringen';

  @override
  String get next => 'Weiter';

  @override
  String get getStarted => 'Los geht\'s';

  @override
  String get genresTitle => 'Was magst du?';

  @override
  String get genresSubtitle =>
      'Wähle mindestens ein Genre für persönliche Empfehlungen.';

  @override
  String genresSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Genres ausgewählt',
      one: '1 Genre ausgewählt',
      zero: 'Kein Genre ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String get save => 'Speichern';

  @override
  String get homeHeadline => 'Was schauen wir heute?';

  @override
  String get sectionTrending => 'Heute im Trend';

  @override
  String get sectionForYou => 'Für dich';

  @override
  String get sectionNowPlaying => 'Im Kino';

  @override
  String get sectionUpcoming => 'Demnächst';

  @override
  String get sectionTopRated => 'Am besten bewertet';

  @override
  String get searchHint => 'Filme suchen';

  @override
  String get searchIdleTitle => 'Was möchtest du sehen?';

  @override
  String get searchIdleSubtitle => 'Beginne, einen Filmtitel einzugeben';

  @override
  String get searchNoResultsTitle => 'Keine Ergebnisse gefunden';

  @override
  String get searchNoResultsSubtitle => 'Versuche einen anderen Suchbegriff';

  @override
  String get errorTitle => 'Etwas ist schiefgelaufen';

  @override
  String get errorConnection =>
      'Überprüfe deine Internetverbindung und versuche es erneut.';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get overview => 'Handlung';

  @override
  String get noOverview => 'Für diesen Film ist keine Handlung verfügbar.';

  @override
  String get cast => 'Besetzung';

  @override
  String get watchOnTitle => 'Wo ansehen';

  @override
  String get providerStream => 'Streamen';

  @override
  String get providerRent => 'Leihen';

  @override
  String get providerBuy => 'Kaufen';

  @override
  String get justWatchAttribution =>
      'Streaming-Daten bereitgestellt von JustWatch.';

  @override
  String get viewAllOptions => 'Alle Optionen ansehen';

  @override
  String get watchTrailer => 'Trailer ansehen';

  @override
  String get addToCalendar => 'Zum Kalender hinzufügen';

  @override
  String get inCalendar => 'Im Kalender';

  @override
  String get addToWatchlist => 'Zu meiner Liste';

  @override
  String get inWatchlist => 'In meiner Liste';

  @override
  String get addedToWatchlist => 'Zu deiner Liste hinzugefügt';

  @override
  String get removedFromWatchlist => 'Aus deiner Liste entfernt';

  @override
  String runtimeMinutes(int minutes) {
    return '$minutes Min.';
  }

  @override
  String get reminderTitle => '🎬 Filmzeit';

  @override
  String reminderBody(String title) {
    return 'Zeit für \"$title\"!';
  }

  @override
  String scheduledSuccess(String title, String date) {
    return '$title zum Kalender hinzugefügt: $date';
  }

  @override
  String get notificationPermissionDenied =>
      'Für Erinnerungen wird die Benachrichtigungsberechtigung benötigt. Der Film wurde trotzdem zum Kalender hinzugefügt.';

  @override
  String get calendarTitle => 'Kalender';

  @override
  String get calendarEmptyTitle => 'Dein Kalender ist leer';

  @override
  String get calendarEmptySubtitle =>
      'Plane einen Filmabend, indem du einen Film auf seiner Detailseite hinzufügst.';

  @override
  String get calendarUpcoming => 'Anstehend';

  @override
  String get calendarPast => 'Vergangen';

  @override
  String get markWatched => 'Als gesehen markieren';

  @override
  String get markUnwatched => 'Als nicht gesehen markieren';

  @override
  String get watchedLabel => 'Gesehen';

  @override
  String get removedFromCalendar => 'Aus dem Kalender entfernt';

  @override
  String get undo => 'Rückgängig';

  @override
  String get clearAll => 'Alle löschen';

  @override
  String get clearAllConfirmTitle => 'Kalender leeren?';

  @override
  String get clearAllConfirmMessage =>
      'Alle Filme und Erinnerungen im Kalender werden gelöscht. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get confirmClear => 'Leeren';

  @override
  String get watchlistTitle => 'Meine Liste';

  @override
  String get watchlistEmptyTitle => 'Deine Liste ist leer';

  @override
  String get watchlistEmptySubtitle =>
      'Speichere Filme, die dir gefallen, mit dem Lesezeichen-Symbol hier.';

  @override
  String get biography => 'Biografie';

  @override
  String get noBiography => 'Keine Biografie verfügbar.';

  @override
  String get born => 'Geboren';

  @override
  String get birthPlace => 'Geburtsort';

  @override
  String get knownFor => 'Bekannt für';

  @override
  String get filmography => 'Filmografie';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get sectionPreferences => 'Präferenzen';

  @override
  String get sectionSupport => 'Support';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsTheme => 'Design';

  @override
  String get themeSystem => 'System';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeLight => 'Hell';

  @override
  String get settingsNotifications => 'Benachrichtigungen';

  @override
  String get settingsNotificationsSubtitle => 'Erinnerungen erhalten';

  @override
  String get settingsGenres => 'Lieblingsgenres';

  @override
  String get settingsGuide => 'App-Anleitung';

  @override
  String get settingsPrivacy => 'Datenschutzerklärung';

  @override
  String get settingsFaq => 'Häufige Fragen';

  @override
  String get aboutDescription =>
      'Filmexplore ist eine moderne App zum Entdecken von Filmen für Filmfans.';

  @override
  String get couldNotOpenLink => 'Link konnte nicht geöffnet werden';

  @override
  String department(String department) {
    String _temp0 = intl.Intl.selectLogic(department, {
      'Acting': 'Schauspiel',
      'Directing': 'Regie',
      'Writing': 'Drehbuch',
      'Production': 'Produktion',
      'Sound': 'Ton',
      'Camera': 'Kamera',
      'Editing': 'Schnitt',
      'Crew': 'Crew',
      'Art': 'Ausstattung',
      'other': '$department',
    });
    return '$_temp0';
  }
}
