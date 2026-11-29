// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get navHome => 'Scopri';

  @override
  String get navSearch => 'Cerca';

  @override
  String get navWatchlist => 'La mia lista';

  @override
  String get navCalendar => 'Calendario';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get chooseLanguageTitle => 'Scegli la lingua';

  @override
  String get chooseLanguageSubtitle => 'Usa l\'app nella tua lingua preferita';

  @override
  String get continueButton => 'Continua';

  @override
  String get onboardingExploreTitle => 'Scopri i film';

  @override
  String get onboardingExploreDesc =>
      'Esplora migliaia di film di tendenza, in sala e in uscita in un unico posto.';

  @override
  String get onboardingScheduleTitle => 'Pianifica la visione';

  @override
  String get onboardingScheduleDesc =>
      'Aggiungi un film al calendario e ricevi un promemoria all\'ora che scegli.';

  @override
  String get onboardingActorsTitle => 'Conosci il cast';

  @override
  String get onboardingActorsDesc =>
      'Leggi le biografie e scopri altri film dei tuoi attori preferiti.';

  @override
  String get onboardingWatchTitle => 'Scopri dove guardarlo';

  @override
  String get onboardingWatchDesc =>
      'Guarda i trailer e scopri su quali piattaforme è disponibile il film.';

  @override
  String get skip => 'Salta';

  @override
  String get next => 'Avanti';

  @override
  String get getStarted => 'Iniziamo';

  @override
  String get genresTitle => 'Cosa ti piace?';

  @override
  String get genresSubtitle =>
      'Scegli almeno un genere per consigli personalizzati.';

  @override
  String genresSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count generi selezionati',
      one: '1 genere selezionato',
      zero: 'Nessun genere selezionato',
    );
    return '$_temp0';
  }

  @override
  String get save => 'Salva';

  @override
  String get homeHeadline => 'Cosa guardiamo oggi?';

  @override
  String get sectionTrending => 'Di tendenza oggi';

  @override
  String get sectionForYou => 'Per te';

  @override
  String get sectionNowPlaying => 'Al cinema';

  @override
  String get sectionUpcoming => 'Prossimamente';

  @override
  String get sectionTopRated => 'I più votati';

  @override
  String get searchHint => 'Cerca film';

  @override
  String get searchIdleTitle => 'Cosa vuoi guardare?';

  @override
  String get searchIdleSubtitle => 'Inizia a digitare il titolo di un film';

  @override
  String get searchNoResultsTitle => 'Nessun risultato';

  @override
  String get searchNoResultsSubtitle => 'Prova un altro termine di ricerca';

  @override
  String get errorTitle => 'Qualcosa è andato storto';

  @override
  String get errorConnection =>
      'Controlla la connessione a internet e riprova.';

  @override
  String get retry => 'Riprova';

  @override
  String get overview => 'Trama';

  @override
  String get noOverview => 'Nessuna trama disponibile per questo film.';

  @override
  String get cast => 'Cast';

  @override
  String get watchOnTitle => 'Dove guardarlo';

  @override
  String get providerStream => 'Streaming';

  @override
  String get providerRent => 'Noleggio';

  @override
  String get providerBuy => 'Acquisto';

  @override
  String get justWatchAttribution =>
      'Dati sulle piattaforme forniti da JustWatch.';

  @override
  String get viewAllOptions => 'Vedi tutte le opzioni';

  @override
  String get watchTrailer => 'Guarda il trailer';

  @override
  String get addToCalendar => 'Aggiungi al calendario';

  @override
  String get inCalendar => 'Nel calendario';

  @override
  String get addToWatchlist => 'Aggiungi alla lista';

  @override
  String get inWatchlist => 'Nella mia lista';

  @override
  String get addedToWatchlist => 'Aggiunto alla tua lista';

  @override
  String get removedFromWatchlist => 'Rimosso dalla tua lista';

  @override
  String runtimeMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get reminderTitle => '🎬 È ora del film';

  @override
  String reminderBody(String title) {
    return 'È ora di guardare \"$title\"!';
  }

  @override
  String scheduledSuccess(String title, String date) {
    return '$title aggiunto al calendario: $date';
  }

  @override
  String get notificationPermissionDenied =>
      'Per i promemoria serve il permesso di notifica. Il film è stato comunque aggiunto al calendario.';

  @override
  String get calendarTitle => 'Calendario';

  @override
  String get calendarEmptyTitle => 'Il tuo calendario è vuoto';

  @override
  String get calendarEmptySubtitle =>
      'Pianifica una visione aggiungendo un film dalla sua pagina di dettaglio.';

  @override
  String get calendarUpcoming => 'In arrivo';

  @override
  String get calendarPast => 'Passati';

  @override
  String get markWatched => 'Segna come visto';

  @override
  String get markUnwatched => 'Segna come non visto';

  @override
  String get watchedLabel => 'Visto';

  @override
  String get removedFromCalendar => 'Rimosso dal calendario';

  @override
  String get undo => 'Annulla';

  @override
  String get clearAll => 'Cancella tutto';

  @override
  String get clearAllConfirmTitle => 'Svuotare il calendario?';

  @override
  String get clearAllConfirmMessage =>
      'Tutti i film e i promemoria del calendario verranno eliminati. L\'operazione non può essere annullata.';

  @override
  String get cancel => 'Annulla';

  @override
  String get confirmClear => 'Svuota';

  @override
  String get watchlistTitle => 'La mia lista';

  @override
  String get watchlistEmptyTitle => 'La tua lista è vuota';

  @override
  String get watchlistEmptySubtitle =>
      'Salva qui i film che ti piacciono con l\'icona del segnalibro.';

  @override
  String get biography => 'Biografia';

  @override
  String get noBiography => 'Nessuna biografia disponibile.';

  @override
  String get born => 'Data di nascita';

  @override
  String get birthPlace => 'Luogo di nascita';

  @override
  String get knownFor => 'Noto per';

  @override
  String get filmography => 'Filmografia';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get sectionPreferences => 'Preferenze';

  @override
  String get sectionSupport => 'Supporto';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeDark => 'Scuro';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get settingsNotifications => 'Notifiche';

  @override
  String get settingsNotificationsSubtitle => 'Ricevi promemoria';

  @override
  String get settingsGenres => 'Generi preferiti';

  @override
  String get settingsGuide => 'Guida dell\'app';

  @override
  String get settingsPrivacy => 'Informativa sulla privacy';

  @override
  String get settingsFaq => 'Domande frequenti';

  @override
  String get aboutDescription =>
      'Filmexplore è un\'app moderna per scoprire film, pensata per i cinefili.';

  @override
  String get couldNotOpenLink => 'Impossibile aprire il link';

  @override
  String department(String department) {
    String _temp0 = intl.Intl.selectLogic(department, {
      'Acting': 'Recitazione',
      'Directing': 'Regia',
      'Writing': 'Sceneggiatura',
      'Production': 'Produzione',
      'Sound': 'Suono',
      'Camera': 'Fotografia',
      'Editing': 'Montaggio',
      'Crew': 'Troupe',
      'Art': 'Scenografia',
      'other': '$department',
    });
    return '$_temp0';
  }
}
