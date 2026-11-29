// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navHome => 'Discover';

  @override
  String get navSearch => 'Search';

  @override
  String get navWatchlist => 'My List';

  @override
  String get navCalendar => 'Calendar';

  @override
  String get navSettings => 'Settings';

  @override
  String get chooseLanguageTitle => 'Choose your language';

  @override
  String get chooseLanguageSubtitle => 'Use the app in your preferred language';

  @override
  String get continueButton => 'Continue';

  @override
  String get onboardingExploreTitle => 'Discover movies';

  @override
  String get onboardingExploreDesc =>
      'Browse thousands of trending, now playing and upcoming movies in one place.';

  @override
  String get onboardingScheduleTitle => 'Plan your watch';

  @override
  String get onboardingScheduleDesc =>
      'Add a movie to your calendar and get reminded at the time you pick.';

  @override
  String get onboardingActorsTitle => 'Meet the cast';

  @override
  String get onboardingActorsDesc =>
      'Read biographies and explore other movies of the actors you love.';

  @override
  String get onboardingWatchTitle => 'Find where to watch';

  @override
  String get onboardingWatchDesc =>
      'Watch trailers and see which platforms stream the movie.';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get getStarted => 'Get started';

  @override
  String get genresTitle => 'What do you like?';

  @override
  String get genresSubtitle =>
      'Pick at least one genre for personalized picks.';

  @override
  String genresSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count genres selected',
      one: '1 genre selected',
      zero: 'No genres selected',
    );
    return '$_temp0';
  }

  @override
  String get save => 'Save';

  @override
  String get homeHeadline => 'What should we watch today?';

  @override
  String get sectionTrending => 'Trending today';

  @override
  String get sectionForYou => 'For you';

  @override
  String get sectionNowPlaying => 'Now playing';

  @override
  String get sectionUpcoming => 'Coming soon';

  @override
  String get sectionTopRated => 'Top rated';

  @override
  String get searchHint => 'Search movies';

  @override
  String get searchIdleTitle => 'What do you want to watch?';

  @override
  String get searchIdleSubtitle => 'Start typing a movie title';

  @override
  String get searchNoResultsTitle => 'No results found';

  @override
  String get searchNoResultsSubtitle => 'Try a different search term';

  @override
  String get errorTitle => 'Something went wrong';

  @override
  String get errorConnection => 'Check your internet connection and try again.';

  @override
  String get retry => 'Try again';

  @override
  String get overview => 'Overview';

  @override
  String get noOverview => 'No overview available for this movie.';

  @override
  String get cast => 'Cast';

  @override
  String get watchOnTitle => 'Where to watch';

  @override
  String get providerStream => 'Stream';

  @override
  String get providerRent => 'Rent';

  @override
  String get providerBuy => 'Buy';

  @override
  String get justWatchAttribution => 'Streaming data provided by JustWatch.';

  @override
  String get viewAllOptions => 'See all options';

  @override
  String get watchTrailer => 'Watch trailer';

  @override
  String get addToCalendar => 'Add to calendar';

  @override
  String get inCalendar => 'In calendar';

  @override
  String get addToWatchlist => 'Add to my list';

  @override
  String get inWatchlist => 'In my list';

  @override
  String get addedToWatchlist => 'Added to your list';

  @override
  String get removedFromWatchlist => 'Removed from your list';

  @override
  String runtimeMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get reminderTitle => '🎬 Movie time';

  @override
  String reminderBody(String title) {
    return 'It\'s time to watch \"$title\"!';
  }

  @override
  String scheduledSuccess(String title, String date) {
    return '$title added to your calendar: $date';
  }

  @override
  String get notificationPermissionDenied =>
      'Notification permission is needed for reminders. The movie was still added to your calendar.';

  @override
  String get calendarTitle => 'Calendar';

  @override
  String get calendarEmptyTitle => 'Your calendar is empty';

  @override
  String get calendarEmptySubtitle =>
      'Plan a watch by adding a movie from its detail page.';

  @override
  String get calendarUpcoming => 'Upcoming';

  @override
  String get calendarPast => 'Past';

  @override
  String get markWatched => 'Mark as watched';

  @override
  String get markUnwatched => 'Mark as unwatched';

  @override
  String get watchedLabel => 'Watched';

  @override
  String get removedFromCalendar => 'Removed from calendar';

  @override
  String get undo => 'Undo';

  @override
  String get clearAll => 'Clear all';

  @override
  String get clearAllConfirmTitle => 'Clear the calendar?';

  @override
  String get clearAllConfirmMessage =>
      'All movies and reminders in your calendar will be deleted. This can\'t be undone.';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirmClear => 'Clear';

  @override
  String get watchlistTitle => 'My List';

  @override
  String get watchlistEmptyTitle => 'Your list is empty';

  @override
  String get watchlistEmptySubtitle =>
      'Save movies you like here with the bookmark icon.';

  @override
  String get biography => 'Biography';

  @override
  String get noBiography => 'No biography available.';

  @override
  String get born => 'Born';

  @override
  String get birthPlace => 'Place of birth';

  @override
  String get knownFor => 'Known for';

  @override
  String get filmography => 'Filmography';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get sectionPreferences => 'Preferences';

  @override
  String get sectionSupport => 'Support';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeLight => 'Light';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsNotificationsSubtitle => 'Get watch reminders';

  @override
  String get settingsGenres => 'Favorite genres';

  @override
  String get settingsGuide => 'App guide';

  @override
  String get settingsPrivacy => 'Privacy policy';

  @override
  String get settingsFaq => 'FAQ';

  @override
  String get aboutDescription =>
      'Filmexplore is a modern movie discovery app for film lovers.';

  @override
  String get couldNotOpenLink => 'Couldn\'t open the link';

  @override
  String department(String department) {
    String _temp0 = intl.Intl.selectLogic(department, {
      'Acting': 'Acting',
      'Directing': 'Directing',
      'Writing': 'Writing',
      'Production': 'Production',
      'Sound': 'Sound',
      'Camera': 'Camera',
      'Editing': 'Editing',
      'Crew': 'Crew',
      'Art': 'Art',
      'other': '$department',
    });
    return '$_temp0';
  }
}
