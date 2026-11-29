import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('ru'),
    Locale('tr'),
  ];

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get navHome;

  /// No description provided for @navSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get navSearch;

  /// No description provided for @navWatchlist.
  ///
  /// In en, this message translates to:
  /// **'My List'**
  String get navWatchlist;

  /// No description provided for @navCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get navCalendar;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @chooseLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get chooseLanguageTitle;

  /// No description provided for @chooseLanguageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use the app in your preferred language'**
  String get chooseLanguageSubtitle;

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @onboardingExploreTitle.
  ///
  /// In en, this message translates to:
  /// **'Discover movies'**
  String get onboardingExploreTitle;

  /// No description provided for @onboardingExploreDesc.
  ///
  /// In en, this message translates to:
  /// **'Browse thousands of trending, now playing and upcoming movies in one place.'**
  String get onboardingExploreDesc;

  /// No description provided for @onboardingScheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Plan your watch'**
  String get onboardingScheduleTitle;

  /// No description provided for @onboardingScheduleDesc.
  ///
  /// In en, this message translates to:
  /// **'Add a movie to your calendar and get reminded at the time you pick.'**
  String get onboardingScheduleDesc;

  /// No description provided for @onboardingActorsTitle.
  ///
  /// In en, this message translates to:
  /// **'Meet the cast'**
  String get onboardingActorsTitle;

  /// No description provided for @onboardingActorsDesc.
  ///
  /// In en, this message translates to:
  /// **'Read biographies and explore other movies of the actors you love.'**
  String get onboardingActorsDesc;

  /// No description provided for @onboardingWatchTitle.
  ///
  /// In en, this message translates to:
  /// **'Find where to watch'**
  String get onboardingWatchTitle;

  /// No description provided for @onboardingWatchDesc.
  ///
  /// In en, this message translates to:
  /// **'Watch trailers and see which platforms stream the movie.'**
  String get onboardingWatchDesc;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @genresTitle.
  ///
  /// In en, this message translates to:
  /// **'What do you like?'**
  String get genresTitle;

  /// No description provided for @genresSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick at least one genre for personalized picks.'**
  String get genresSubtitle;

  /// No description provided for @genresSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No genres selected} =1{1 genre selected} other{{count} genres selected}}'**
  String genresSelectedCount(int count);

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @homeHeadline.
  ///
  /// In en, this message translates to:
  /// **'What should we watch today?'**
  String get homeHeadline;

  /// No description provided for @sectionTrending.
  ///
  /// In en, this message translates to:
  /// **'Trending today'**
  String get sectionTrending;

  /// No description provided for @sectionForYou.
  ///
  /// In en, this message translates to:
  /// **'For you'**
  String get sectionForYou;

  /// No description provided for @sectionNowPlaying.
  ///
  /// In en, this message translates to:
  /// **'Now playing'**
  String get sectionNowPlaying;

  /// No description provided for @sectionUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get sectionUpcoming;

  /// No description provided for @sectionTopRated.
  ///
  /// In en, this message translates to:
  /// **'Top rated'**
  String get sectionTopRated;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search movies'**
  String get searchHint;

  /// No description provided for @searchIdleTitle.
  ///
  /// In en, this message translates to:
  /// **'What do you want to watch?'**
  String get searchIdleTitle;

  /// No description provided for @searchIdleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Start typing a movie title'**
  String get searchIdleSubtitle;

  /// No description provided for @searchNoResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get searchNoResultsTitle;

  /// No description provided for @searchNoResultsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Try a different search term'**
  String get searchNoResultsSubtitle;

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get errorTitle;

  /// No description provided for @errorConnection.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection and try again.'**
  String get errorConnection;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @overview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overview;

  /// No description provided for @noOverview.
  ///
  /// In en, this message translates to:
  /// **'No overview available for this movie.'**
  String get noOverview;

  /// No description provided for @cast.
  ///
  /// In en, this message translates to:
  /// **'Cast'**
  String get cast;

  /// No description provided for @watchOnTitle.
  ///
  /// In en, this message translates to:
  /// **'Where to watch'**
  String get watchOnTitle;

  /// No description provided for @providerStream.
  ///
  /// In en, this message translates to:
  /// **'Stream'**
  String get providerStream;

  /// No description provided for @providerRent.
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get providerRent;

  /// No description provided for @providerBuy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get providerBuy;

  /// No description provided for @justWatchAttribution.
  ///
  /// In en, this message translates to:
  /// **'Streaming data provided by JustWatch.'**
  String get justWatchAttribution;

  /// No description provided for @viewAllOptions.
  ///
  /// In en, this message translates to:
  /// **'See all options'**
  String get viewAllOptions;

  /// No description provided for @watchTrailer.
  ///
  /// In en, this message translates to:
  /// **'Watch trailer'**
  String get watchTrailer;

  /// No description provided for @addToCalendar.
  ///
  /// In en, this message translates to:
  /// **'Add to calendar'**
  String get addToCalendar;

  /// No description provided for @inCalendar.
  ///
  /// In en, this message translates to:
  /// **'In calendar'**
  String get inCalendar;

  /// No description provided for @addToWatchlist.
  ///
  /// In en, this message translates to:
  /// **'Add to my list'**
  String get addToWatchlist;

  /// No description provided for @inWatchlist.
  ///
  /// In en, this message translates to:
  /// **'In my list'**
  String get inWatchlist;

  /// No description provided for @addedToWatchlist.
  ///
  /// In en, this message translates to:
  /// **'Added to your list'**
  String get addedToWatchlist;

  /// No description provided for @removedFromWatchlist.
  ///
  /// In en, this message translates to:
  /// **'Removed from your list'**
  String get removedFromWatchlist;

  /// No description provided for @runtimeMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String runtimeMinutes(int minutes);

  /// No description provided for @reminderTitle.
  ///
  /// In en, this message translates to:
  /// **'🎬 Movie time'**
  String get reminderTitle;

  /// No description provided for @reminderBody.
  ///
  /// In en, this message translates to:
  /// **'It\'s time to watch \"{title}\"!'**
  String reminderBody(String title);

  /// No description provided for @scheduledSuccess.
  ///
  /// In en, this message translates to:
  /// **'{title} added to your calendar: {date}'**
  String scheduledSuccess(String title, String date);

  /// No description provided for @notificationPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Notification permission is needed for reminders. The movie was still added to your calendar.'**
  String get notificationPermissionDenied;

  /// No description provided for @calendarTitle.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendarTitle;

  /// No description provided for @calendarEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your calendar is empty'**
  String get calendarEmptyTitle;

  /// No description provided for @calendarEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Plan a watch by adding a movie from its detail page.'**
  String get calendarEmptySubtitle;

  /// No description provided for @calendarUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get calendarUpcoming;

  /// No description provided for @calendarPast.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get calendarPast;

  /// No description provided for @markWatched.
  ///
  /// In en, this message translates to:
  /// **'Mark as watched'**
  String get markWatched;

  /// No description provided for @markUnwatched.
  ///
  /// In en, this message translates to:
  /// **'Mark as unwatched'**
  String get markUnwatched;

  /// No description provided for @watchedLabel.
  ///
  /// In en, this message translates to:
  /// **'Watched'**
  String get watchedLabel;

  /// No description provided for @removedFromCalendar.
  ///
  /// In en, this message translates to:
  /// **'Removed from calendar'**
  String get removedFromCalendar;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get clearAll;

  /// No description provided for @clearAllConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear the calendar?'**
  String get clearAllConfirmTitle;

  /// No description provided for @clearAllConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'All movies and reminders in your calendar will be deleted. This can\'t be undone.'**
  String get clearAllConfirmMessage;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirmClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get confirmClear;

  /// No description provided for @watchlistTitle.
  ///
  /// In en, this message translates to:
  /// **'My List'**
  String get watchlistTitle;

  /// No description provided for @watchlistEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your list is empty'**
  String get watchlistEmptyTitle;

  /// No description provided for @watchlistEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save movies you like here with the bookmark icon.'**
  String get watchlistEmptySubtitle;

  /// No description provided for @biography.
  ///
  /// In en, this message translates to:
  /// **'Biography'**
  String get biography;

  /// No description provided for @noBiography.
  ///
  /// In en, this message translates to:
  /// **'No biography available.'**
  String get noBiography;

  /// No description provided for @born.
  ///
  /// In en, this message translates to:
  /// **'Born'**
  String get born;

  /// No description provided for @birthPlace.
  ///
  /// In en, this message translates to:
  /// **'Place of birth'**
  String get birthPlace;

  /// No description provided for @knownFor.
  ///
  /// In en, this message translates to:
  /// **'Known for'**
  String get knownFor;

  /// No description provided for @filmography.
  ///
  /// In en, this message translates to:
  /// **'Filmography'**
  String get filmography;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @sectionPreferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get sectionPreferences;

  /// No description provided for @sectionSupport.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get sectionSupport;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @settingsNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotifications;

  /// No description provided for @settingsNotificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get watch reminders'**
  String get settingsNotificationsSubtitle;

  /// No description provided for @settingsGenres.
  ///
  /// In en, this message translates to:
  /// **'Favorite genres'**
  String get settingsGenres;

  /// No description provided for @settingsGuide.
  ///
  /// In en, this message translates to:
  /// **'App guide'**
  String get settingsGuide;

  /// No description provided for @settingsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get settingsPrivacy;

  /// No description provided for @settingsFaq.
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get settingsFaq;

  /// No description provided for @aboutDescription.
  ///
  /// In en, this message translates to:
  /// **'Filmexplore is a modern movie discovery app for film lovers.'**
  String get aboutDescription;

  /// No description provided for @couldNotOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the link'**
  String get couldNotOpenLink;

  /// No description provided for @department.
  ///
  /// In en, this message translates to:
  /// **'{department, select, Acting{Acting} Directing{Directing} Writing{Writing} Production{Production} Sound{Sound} Camera{Camera} Editing{Editing} Crew{Crew} Art{Art} other{{department}}}'**
  String department(String department);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'it',
    'ru',
    'tr',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
