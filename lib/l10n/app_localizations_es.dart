// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get navHome => 'Descubrir';

  @override
  String get navSearch => 'Buscar';

  @override
  String get navWatchlist => 'Mi lista';

  @override
  String get navCalendar => 'Calendario';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get chooseLanguageTitle => 'Elige tu idioma';

  @override
  String get chooseLanguageSubtitle => 'Usa la app en tu idioma preferido';

  @override
  String get continueButton => 'Continuar';

  @override
  String get onboardingExploreTitle => 'Descubre películas';

  @override
  String get onboardingExploreDesc =>
      'Explora miles de películas en tendencia, en cartelera y próximos estrenos en un solo lugar.';

  @override
  String get onboardingScheduleTitle => 'Planifica qué ver';

  @override
  String get onboardingScheduleDesc =>
      'Añade una película a tu calendario y recibe un recordatorio a la hora que elijas.';

  @override
  String get onboardingActorsTitle => 'Conoce al reparto';

  @override
  String get onboardingActorsDesc =>
      'Lee biografías y descubre otras películas de tus actores favoritos.';

  @override
  String get onboardingWatchTitle => 'Encuentra dónde verla';

  @override
  String get onboardingWatchDesc =>
      'Mira tráilers y descubre en qué plataformas está la película.';

  @override
  String get skip => 'Omitir';

  @override
  String get next => 'Siguiente';

  @override
  String get getStarted => 'Empezar';

  @override
  String get genresTitle => '¿Qué te gusta?';

  @override
  String get genresSubtitle =>
      'Elige al menos un género para recomendaciones personalizadas.';

  @override
  String genresSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count géneros seleccionados',
      one: '1 género seleccionado',
      zero: 'Ningún género seleccionado',
    );
    return '$_temp0';
  }

  @override
  String get save => 'Guardar';

  @override
  String get homeHeadline => '¿Qué vemos hoy?';

  @override
  String get sectionTrending => 'Tendencias de hoy';

  @override
  String get sectionForYou => 'Para ti';

  @override
  String get sectionNowPlaying => 'En cartelera';

  @override
  String get sectionUpcoming => 'Próximamente';

  @override
  String get sectionTopRated => 'Mejor valoradas';

  @override
  String get searchHint => 'Buscar películas';

  @override
  String get searchIdleTitle => '¿Qué quieres ver?';

  @override
  String get searchIdleSubtitle =>
      'Empieza a escribir el título de una película';

  @override
  String get searchNoResultsTitle => 'No se encontraron resultados';

  @override
  String get searchNoResultsSubtitle => 'Prueba con otro término de búsqueda';

  @override
  String get errorTitle => 'Algo salió mal';

  @override
  String get errorConnection =>
      'Comprueba tu conexión a internet e inténtalo de nuevo.';

  @override
  String get retry => 'Reintentar';

  @override
  String get overview => 'Sinopsis';

  @override
  String get noOverview => 'No hay sinopsis disponible para esta película.';

  @override
  String get cast => 'Reparto';

  @override
  String get watchOnTitle => 'Dónde ver';

  @override
  String get providerStream => 'Streaming';

  @override
  String get providerRent => 'Alquilar';

  @override
  String get providerBuy => 'Comprar';

  @override
  String get justWatchAttribution =>
      'Datos de plataformas proporcionados por JustWatch.';

  @override
  String get viewAllOptions => 'Ver todas las opciones';

  @override
  String get watchTrailer => 'Ver tráiler';

  @override
  String get addToCalendar => 'Añadir al calendario';

  @override
  String get inCalendar => 'En el calendario';

  @override
  String get addToWatchlist => 'Añadir a mi lista';

  @override
  String get inWatchlist => 'En mi lista';

  @override
  String get addedToWatchlist => 'Añadida a tu lista';

  @override
  String get removedFromWatchlist => 'Eliminada de tu lista';

  @override
  String runtimeMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get reminderTitle => '🎬 Hora de la película';

  @override
  String reminderBody(String title) {
    return '¡Es hora de ver \"$title\"!';
  }

  @override
  String scheduledSuccess(String title, String date) {
    return '$title añadida a tu calendario: $date';
  }

  @override
  String get notificationPermissionDenied =>
      'Se necesita permiso de notificaciones para los recordatorios. La película se añadió igualmente al calendario.';

  @override
  String get calendarTitle => 'Calendario';

  @override
  String get calendarEmptyTitle => 'Tu calendario está vacío';

  @override
  String get calendarEmptySubtitle =>
      'Planifica qué ver añadiendo una película desde su página de detalles.';

  @override
  String get calendarUpcoming => 'Próximas';

  @override
  String get calendarPast => 'Pasadas';

  @override
  String get markWatched => 'Marcar como vista';

  @override
  String get markUnwatched => 'Marcar como no vista';

  @override
  String get watchedLabel => 'Vista';

  @override
  String get removedFromCalendar => 'Eliminada del calendario';

  @override
  String get undo => 'Deshacer';

  @override
  String get clearAll => 'Borrar todo';

  @override
  String get clearAllConfirmTitle => '¿Vaciar el calendario?';

  @override
  String get clearAllConfirmMessage =>
      'Se eliminarán todas las películas y recordatorios del calendario. Esta acción no se puede deshacer.';

  @override
  String get cancel => 'Cancelar';

  @override
  String get confirmClear => 'Borrar';

  @override
  String get watchlistTitle => 'Mi lista';

  @override
  String get watchlistEmptyTitle => 'Tu lista está vacía';

  @override
  String get watchlistEmptySubtitle =>
      'Guarda aquí las películas que te gusten con el icono de marcador.';

  @override
  String get biography => 'Biografía';

  @override
  String get noBiography => 'No hay biografía disponible.';

  @override
  String get born => 'Fecha de nacimiento';

  @override
  String get birthPlace => 'Lugar de nacimiento';

  @override
  String get knownFor => 'Conocido por';

  @override
  String get filmography => 'Filmografía';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get sectionPreferences => 'Preferencias';

  @override
  String get sectionSupport => 'Soporte';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeLight => 'Claro';

  @override
  String get settingsNotifications => 'Notificaciones';

  @override
  String get settingsNotificationsSubtitle => 'Recibir recordatorios';

  @override
  String get settingsGenres => 'Géneros favoritos';

  @override
  String get settingsGuide => 'Guía de la app';

  @override
  String get settingsPrivacy => 'Política de privacidad';

  @override
  String get settingsFaq => 'Preguntas frecuentes';

  @override
  String get aboutDescription =>
      'Filmexplore es una app moderna para descubrir películas, pensada para cinéfilos.';

  @override
  String get couldNotOpenLink => 'No se pudo abrir el enlace';

  @override
  String department(String department) {
    String _temp0 = intl.Intl.selectLogic(department, {
      'Acting': 'Interpretación',
      'Directing': 'Dirección',
      'Writing': 'Guion',
      'Production': 'Producción',
      'Sound': 'Sonido',
      'Camera': 'Cámara',
      'Editing': 'Montaje',
      'Crew': 'Equipo',
      'Art': 'Arte',
      'other': '$department',
    });
    return '$_temp0';
  }
}
