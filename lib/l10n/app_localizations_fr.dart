// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get navHome => 'Découvrir';

  @override
  String get navSearch => 'Recherche';

  @override
  String get navWatchlist => 'Ma liste';

  @override
  String get navCalendar => 'Calendrier';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get chooseLanguageTitle => 'Choisissez votre langue';

  @override
  String get chooseLanguageSubtitle =>
      'Utilisez l\'application dans votre langue préférée';

  @override
  String get continueButton => 'Continuer';

  @override
  String get onboardingExploreTitle => 'Découvrez des films';

  @override
  String get onboardingExploreDesc =>
      'Parcourez des milliers de films tendance, à l\'affiche et à venir au même endroit.';

  @override
  String get onboardingScheduleTitle => 'Planifiez vos séances';

  @override
  String get onboardingScheduleDesc =>
      'Ajoutez un film à votre calendrier et recevez un rappel à l\'heure choisie.';

  @override
  String get onboardingActorsTitle => 'Découvrez les acteurs';

  @override
  String get onboardingActorsDesc =>
      'Lisez les biographies et explorez les autres films de vos acteurs préférés.';

  @override
  String get onboardingWatchTitle => 'Trouvez où regarder';

  @override
  String get onboardingWatchDesc =>
      'Regardez les bandes-annonces et voyez sur quelles plateformes le film est disponible.';

  @override
  String get skip => 'Passer';

  @override
  String get next => 'Suivant';

  @override
  String get getStarted => 'Commencer';

  @override
  String get genresTitle => 'Qu\'aimez-vous ?';

  @override
  String get genresSubtitle =>
      'Choisissez au moins un genre pour des suggestions personnalisées.';

  @override
  String genresSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count genres sélectionnés',
      one: '1 genre sélectionné',
      zero: 'Aucun genre sélectionné',
    );
    return '$_temp0';
  }

  @override
  String get save => 'Enregistrer';

  @override
  String get homeHeadline => 'Qu\'est-ce qu\'on regarde aujourd\'hui ?';

  @override
  String get sectionTrending => 'Tendances du jour';

  @override
  String get sectionForYou => 'Pour vous';

  @override
  String get sectionNowPlaying => 'À l\'affiche';

  @override
  String get sectionUpcoming => 'Prochainement';

  @override
  String get sectionTopRated => 'Les mieux notés';

  @override
  String get searchHint => 'Rechercher des films';

  @override
  String get searchIdleTitle => 'Que voulez-vous regarder ?';

  @override
  String get searchIdleSubtitle => 'Commencez à taper le titre d\'un film';

  @override
  String get searchNoResultsTitle => 'Aucun résultat';

  @override
  String get searchNoResultsSubtitle => 'Essayez un autre terme de recherche';

  @override
  String get errorTitle => 'Un problème est survenu';

  @override
  String get errorConnection =>
      'Vérifiez votre connexion internet et réessayez.';

  @override
  String get retry => 'Réessayer';

  @override
  String get overview => 'Synopsis';

  @override
  String get noOverview => 'Aucun synopsis disponible pour ce film.';

  @override
  String get cast => 'Distribution';

  @override
  String get watchOnTitle => 'Où regarder';

  @override
  String get providerStream => 'Streaming';

  @override
  String get providerRent => 'Louer';

  @override
  String get providerBuy => 'Acheter';

  @override
  String get justWatchAttribution =>
      'Données de streaming fournies par JustWatch.';

  @override
  String get viewAllOptions => 'Voir toutes les options';

  @override
  String get watchTrailer => 'Voir la bande-annonce';

  @override
  String get addToCalendar => 'Ajouter au calendrier';

  @override
  String get inCalendar => 'Dans le calendrier';

  @override
  String get addToWatchlist => 'Ajouter à ma liste';

  @override
  String get inWatchlist => 'Dans ma liste';

  @override
  String get addedToWatchlist => 'Ajouté à votre liste';

  @override
  String get removedFromWatchlist => 'Retiré de votre liste';

  @override
  String runtimeMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get reminderTitle => '🎬 C\'est l\'heure du film';

  @override
  String reminderBody(String title) {
    return 'C\'est le moment de regarder « $title » !';
  }

  @override
  String scheduledSuccess(String title, String date) {
    return '$title ajouté à votre calendrier : $date';
  }

  @override
  String get notificationPermissionDenied =>
      'L\'autorisation de notifications est nécessaire pour les rappels. Le film a quand même été ajouté au calendrier.';

  @override
  String get calendarTitle => 'Calendrier';

  @override
  String get calendarEmptyTitle => 'Votre calendrier est vide';

  @override
  String get calendarEmptySubtitle =>
      'Planifiez une séance en ajoutant un film depuis sa page de détails.';

  @override
  String get calendarUpcoming => 'À venir';

  @override
  String get calendarPast => 'Passés';

  @override
  String get markWatched => 'Marquer comme vu';

  @override
  String get markUnwatched => 'Marquer comme non vu';

  @override
  String get watchedLabel => 'Vu';

  @override
  String get removedFromCalendar => 'Retiré du calendrier';

  @override
  String get undo => 'Annuler';

  @override
  String get clearAll => 'Tout effacer';

  @override
  String get clearAllConfirmTitle => 'Vider le calendrier ?';

  @override
  String get clearAllConfirmMessage =>
      'Tous les films et rappels du calendrier seront supprimés. Cette action est irréversible.';

  @override
  String get cancel => 'Annuler';

  @override
  String get confirmClear => 'Vider';

  @override
  String get watchlistTitle => 'Ma liste';

  @override
  String get watchlistEmptyTitle => 'Votre liste est vide';

  @override
  String get watchlistEmptySubtitle =>
      'Enregistrez ici les films que vous aimez avec l\'icône de signet.';

  @override
  String get biography => 'Biographie';

  @override
  String get noBiography => 'Aucune biographie disponible.';

  @override
  String get born => 'Naissance';

  @override
  String get birthPlace => 'Lieu de naissance';

  @override
  String get knownFor => 'Connu pour';

  @override
  String get filmography => 'Filmographie';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get sectionPreferences => 'Préférences';

  @override
  String get sectionSupport => 'Assistance';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsTheme => 'Thème';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeLight => 'Clair';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsNotificationsSubtitle => 'Recevoir des rappels';

  @override
  String get settingsGenres => 'Genres préférés';

  @override
  String get settingsGuide => 'Guide de l\'application';

  @override
  String get settingsPrivacy => 'Politique de confidentialité';

  @override
  String get settingsFaq => 'FAQ';

  @override
  String get aboutDescription =>
      'Filmexplore est une application moderne de découverte de films pour les cinéphiles.';

  @override
  String get couldNotOpenLink => 'Impossible d\'ouvrir le lien';

  @override
  String department(String department) {
    String _temp0 = intl.Intl.selectLogic(department, {
      'Acting': 'Interprétation',
      'Directing': 'Réalisation',
      'Writing': 'Scénario',
      'Production': 'Production',
      'Sound': 'Son',
      'Camera': 'Image',
      'Editing': 'Montage',
      'Crew': 'Équipe',
      'Art': 'Décors',
      'other': '$department',
    });
    return '$_temp0';
  }
}
