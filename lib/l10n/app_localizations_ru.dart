// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get navHome => 'Обзор';

  @override
  String get navSearch => 'Поиск';

  @override
  String get navWatchlist => 'Мой список';

  @override
  String get navCalendar => 'Календарь';

  @override
  String get navSettings => 'Настройки';

  @override
  String get chooseLanguageTitle => 'Выберите язык';

  @override
  String get chooseLanguageSubtitle =>
      'Используйте приложение на удобном языке';

  @override
  String get continueButton => 'Продолжить';

  @override
  String get onboardingExploreTitle => 'Открывайте фильмы';

  @override
  String get onboardingExploreDesc =>
      'Тысячи популярных, идущих в кино и ожидаемых фильмов в одном месте.';

  @override
  String get onboardingScheduleTitle => 'Планируйте просмотр';

  @override
  String get onboardingScheduleDesc =>
      'Добавьте фильм в календарь и получите напоминание в выбранное время.';

  @override
  String get onboardingActorsTitle => 'Знакомьтесь с актёрами';

  @override
  String get onboardingActorsDesc =>
      'Читайте биографии и находите другие фильмы любимых актёров.';

  @override
  String get onboardingWatchTitle => 'Узнайте, где смотреть';

  @override
  String get onboardingWatchDesc =>
      'Смотрите трейлеры и узнавайте, на каких платформах доступен фильм.';

  @override
  String get skip => 'Пропустить';

  @override
  String get next => 'Далее';

  @override
  String get getStarted => 'Начать';

  @override
  String get genresTitle => 'Что вам нравится?';

  @override
  String get genresSubtitle =>
      'Выберите хотя бы один жанр для персональных рекомендаций.';

  @override
  String genresSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выбрано $count жанра',
      many: 'Выбрано $count жанров',
      few: 'Выбрано $count жанра',
      one: 'Выбран $count жанр',
      zero: 'Жанры не выбраны',
    );
    return '$_temp0';
  }

  @override
  String get save => 'Сохранить';

  @override
  String get homeHeadline => 'Что посмотрим сегодня?';

  @override
  String get sectionTrending => 'В тренде сегодня';

  @override
  String get sectionForYou => 'Для вас';

  @override
  String get sectionNowPlaying => 'Сейчас в кино';

  @override
  String get sectionUpcoming => 'Скоро';

  @override
  String get sectionTopRated => 'Лучшие по рейтингу';

  @override
  String get searchHint => 'Поиск фильмов';

  @override
  String get searchIdleTitle => 'Что хотите посмотреть?';

  @override
  String get searchIdleSubtitle => 'Начните вводить название фильма';

  @override
  String get searchNoResultsTitle => 'Ничего не найдено';

  @override
  String get searchNoResultsSubtitle => 'Попробуйте другой запрос';

  @override
  String get errorTitle => 'Что-то пошло не так';

  @override
  String get errorConnection =>
      'Проверьте подключение к интернету и попробуйте снова.';

  @override
  String get retry => 'Повторить';

  @override
  String get overview => 'Описание';

  @override
  String get noOverview => 'Описание этого фильма отсутствует.';

  @override
  String get cast => 'В ролях';

  @override
  String get watchOnTitle => 'Где посмотреть';

  @override
  String get providerStream => 'Подписка';

  @override
  String get providerRent => 'Аренда';

  @override
  String get providerBuy => 'Покупка';

  @override
  String get justWatchAttribution =>
      'Данные о платформах предоставлены JustWatch.';

  @override
  String get viewAllOptions => 'Все варианты';

  @override
  String get watchTrailer => 'Смотреть трейлер';

  @override
  String get addToCalendar => 'В календарь';

  @override
  String get inCalendar => 'В календаре';

  @override
  String get addToWatchlist => 'В мой список';

  @override
  String get inWatchlist => 'В моём списке';

  @override
  String get addedToWatchlist => 'Добавлено в ваш список';

  @override
  String get removedFromWatchlist => 'Удалено из вашего списка';

  @override
  String runtimeMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String get reminderTitle => '🎬 Время кино';

  @override
  String reminderBody(String title) {
    return 'Пора смотреть «$title»!';
  }

  @override
  String scheduledSuccess(String title, String date) {
    return '$title добавлен в календарь: $date';
  }

  @override
  String get notificationPermissionDenied =>
      'Для напоминаний нужно разрешение на уведомления. Фильм всё равно добавлен в календарь.';

  @override
  String get calendarTitle => 'Календарь';

  @override
  String get calendarEmptyTitle => 'Ваш календарь пуст';

  @override
  String get calendarEmptySubtitle =>
      'Запланируйте просмотр, добавив фильм со страницы фильма.';

  @override
  String get calendarUpcoming => 'Предстоящие';

  @override
  String get calendarPast => 'Прошедшие';

  @override
  String get markWatched => 'Отметить как просмотренный';

  @override
  String get markUnwatched => 'Отметить как непросмотренный';

  @override
  String get watchedLabel => 'Просмотрено';

  @override
  String get removedFromCalendar => 'Удалено из календаря';

  @override
  String get undo => 'Отменить';

  @override
  String get clearAll => 'Очистить всё';

  @override
  String get clearAllConfirmTitle => 'Очистить календарь?';

  @override
  String get clearAllConfirmMessage =>
      'Все фильмы и напоминания в календаре будут удалены. Это действие нельзя отменить.';

  @override
  String get cancel => 'Отмена';

  @override
  String get confirmClear => 'Очистить';

  @override
  String get watchlistTitle => 'Мой список';

  @override
  String get watchlistEmptyTitle => 'Ваш список пуст';

  @override
  String get watchlistEmptySubtitle =>
      'Сохраняйте понравившиеся фильмы с помощью значка закладки.';

  @override
  String get biography => 'Биография';

  @override
  String get noBiography => 'Биография отсутствует.';

  @override
  String get born => 'Дата рождения';

  @override
  String get birthPlace => 'Место рождения';

  @override
  String get knownFor => 'Известен как';

  @override
  String get filmography => 'Фильмография';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get sectionPreferences => 'Предпочтения';

  @override
  String get sectionSupport => 'Поддержка';

  @override
  String get settingsLanguage => 'Язык';

  @override
  String get settingsTheme => 'Тема';

  @override
  String get themeSystem => 'Системная';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get themeLight => 'Светлая';

  @override
  String get settingsNotifications => 'Уведомления';

  @override
  String get settingsNotificationsSubtitle => 'Получать напоминания';

  @override
  String get settingsGenres => 'Любимые жанры';

  @override
  String get settingsGuide => 'Обзор приложения';

  @override
  String get settingsPrivacy => 'Политика конфиденциальности';

  @override
  String get settingsFaq => 'Частые вопросы';

  @override
  String get aboutDescription =>
      'Filmexplore — современное приложение для поиска фильмов для любителей кино.';

  @override
  String get couldNotOpenLink => 'Не удалось открыть ссылку';

  @override
  String department(String department) {
    String _temp0 = intl.Intl.selectLogic(department, {
      'Acting': 'Актёрское мастерство',
      'Directing': 'Режиссура',
      'Writing': 'Сценарий',
      'Production': 'Продюсирование',
      'Sound': 'Звук',
      'Camera': 'Операторская работа',
      'Editing': 'Монтаж',
      'Crew': 'Съёмочная группа',
      'Art': 'Художник',
      'other': '$department',
    });
    return '$_temp0';
  }
}
