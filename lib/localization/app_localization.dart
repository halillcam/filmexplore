// Desteklenen Diller
enum AppLanguage { turkish, english, spanish, german, french, russian, italian }

extension AppLanguageExt on AppLanguage {
  String get code {
    switch (this) {
      case AppLanguage.turkish:
        return 'tr';
      case AppLanguage.english:
        return 'en';
      case AppLanguage.spanish:
        return 'es';
      case AppLanguage.german:
        return 'de';
      case AppLanguage.french:
        return 'fr';
      case AppLanguage.russian:
        return 'ru';
      case AppLanguage.italian:
        return 'it';
    }
  }

  String get name {
    switch (this) {
      case AppLanguage.turkish:
        return 'Türkçe';
      case AppLanguage.english:
        return 'English';
      case AppLanguage.spanish:
        return 'Español';
      case AppLanguage.german:
        return 'Deutsch';
      case AppLanguage.french:
        return 'Français';
      case AppLanguage.russian:
        return 'Русский';
      case AppLanguage.italian:
        return 'Italiano';
    }
  }
}

/// Tüm uygulama stringleri burada tanımlanır
class AppLocalization {
  static const Map<String, Map<String, String>> _localizedValues = {
    'tr': {
      // AppBar & Navigation
      'filmexplore': 'Filmexplore',
      'search': 'Ara',
      'calendar': 'Takvim',
      'settings': 'Ayarlar',
      'about': 'Uygulama Hakkında',

      // Language Selection
      'select_language': 'Dil Seçin',
      'language_subtitle': 'Tercih ettiğiniz dili seçerek başlayın',
      'continue': 'Devam Et',

      // Onboarding
      'onboarding_explore_title': 'Filmleri Keşfet',
      'onboarding_explore_desc':
          'Dünyanın dört bir yanından en yeni filmlerin geniş koleksiyonunun içinde dolaşın. Çeşitli türlerde binlerce film bulun.',
      'onboarding_schedule_title': 'Filmlerinizi Planlayın',
      'onboarding_schedule_desc':
          'İzlemek istediğiniz filmi ekleyin ve belirttiğiniz tarih ve saate geldiğinde bildirim alın.',
      'onboarding_actors_title': 'Oyuncu Bilgileri',
      'onboarding_actors_desc':
          'Favori oyunculara göz atın, biyografileri okuyun ve oynadıkları diğer filmleri keşfedin.',
      'onboarding_watch_title': 'İzleme Seçenekleri',
      'onboarding_watch_desc':
          'Nerede izleyebileceğinizi bulun, film fragmanlarını izleyin ve tüm platformları görün.',
      'onboarding_skip': 'Atla',
      'onboarding_next': 'Sonraki',
      'onboarding_previous': 'Önceki',
      'onboarding_get_started': 'Başlayın',
      'help_and_support': 'Yardım ve Destek',
      'app_walkthrough': 'Uygulama Rehberi',
      'walkthrough_confirm':
          'Uygulamamızın özelliklerini öğrenmek için rehberi izlemek ister misiniz?',
      'walkthrough_yes': 'Evet, Başla',
      'walkthrough_no': 'İptal',

      // Category Selection
      'select_categories': 'Kategorileri Seç',
      'category_subtitle': 'Hoşgeldiniz! Zevkinize göre kategorileri seçin.',
      'loading_categories': 'Kategoriler yükleniyor...',
      'select_categories_warning': 'Lütfen en az bir kategori seçin.',
      'warning': 'Uyarı',

      // Search
      'search_hint': 'Film ara...',
      'searching': 'Aranıyor...',
      'search_empty_title': 'Film aramak için yukarıdaki alana yazın',
      'no_results': 'Aradığınız filme ait sonuç bulunamadı',
      'try_different': 'Farklı bir arama terimi deneyin',
      'search_error': 'Arama sırasında bir hata oluştu',

      // Sections
      'personalized': 'Size Özel',
      'trending': 'Trend Filmler',
      'upcoming': 'Yakında Çıkacak Filmler',

      // Genres / Kategoriler
      'action': 'Aksiyon',
      'comedy': 'Komedi',
      'crime': 'Suç',
      'documentary': 'Belgesel',
      'drama': 'Drama',
      'family': 'Aile',
      'fantasy': 'Fantezi',
      'history': 'Tarih',
      'horror': 'Korku',
      'music': 'Müzik',
      'mystery': 'Gizem',
      'romance': 'Romantik',
      'science_fiction': 'Bilim Kurgu',
      'thriller': 'Gerilim',
      'war': 'Savaş',
      'western': 'Batı',

      // Details Screen
      'release_date': 'Çıkış Tarihi',
      'rating': 'Puan',
      'overview': 'Özet',
      'no_summary': 'Bu film için özet bilgisi bulunmamaktadır.',
      'cast': 'Oyuncular',
      'add_to_calendar': 'Takvime Ekle',
      'watch_trailer': 'Fragmanı İzle',
      'not_found': 'Poster bulunamadı',
      'select_time': 'Hatırlatma Saati Seçin',
      'movie_reminder_title': '🎬 Film Hatırlatıcısı',
      'movie_reminder_body': 'Bugün "{title}" filmini izleme zamanı!',
      'reminder_channel_name': 'Film Hatırlatıcıları',
      'reminder_channel_desc': 'İzlenecek filmler için hatırlatıcılar',
      'notification_permission_required':
          'Bildirim izni gerekli. Lütfen ayarlardan bildirimleri açın.',

      // Calendar
      'select_date': 'İzleme tarihi seçin',
      'cancel': 'İptal',
      'ok': 'Tamam',
      'movie_added': '{title} filmi {date} {time} tarihine eklendi',
      'movie_added_success': 'Film başarıyla takvime eklendi!',
      'date_error': 'Tarih seçerken bir hata oluştu',
      'calendar_title': 'Film Takvimi',
      'movies_loading': 'Filmler yükleniyor...',
      'no_movies': 'Takviminizde film bulunmamaktadır',
      'refresh': 'Yenile',
      'clear_all': 'Tümünü Temizle',
      'all_movies_cleared': 'Tüm filmler takvimden temizlendi!',
      'clear_error': 'Filmler temizlenirken bir hata oluştu!',
      'confirm_clear_all': 'Tümünü Temizle',
      'confirm_clear_message':
          'Takvimdeki tüm filmleri silmek istediğinizden emin misiniz? Bu işlem geri alınamaz.',
      'confirm_yes': 'Evet, Temizle',
      'confirm_no': 'Hayır',
      'watched': 'Film izlendi olarak işaretlendi!',
      'not_watched': 'Film izlenmedi olarak işaretlendi!',
      'watched_label': 'İzlendi',
      'production_date': 'Yapım',
      'january': 'Ocak',
      'february': 'Şubat',
      'march': 'Mart',
      'april': 'Nisan',
      'may': 'Mayıs',
      'june': 'Haziran',
      'july': 'Temmuz',
      'august': 'Ağustos',
      'september': 'Eylül',
      'october': 'Ekim',
      'november': 'Kasım',
      'december': 'Aralık',

      // Settings
      'language': 'Dil',
      'language_setting': 'Dil Ayarı',
      'change_language': 'Dili Değiştir',
      'about_description':
          'Filmexplore, sinema severler için tasarlanmış modern bir film keşif uygulamasıdır.',
      'notifications_settings': 'Bildirim Ayarları',
      'enable_notifications': 'Bildirimleri Etkinleştir',
      'notifications_enabled': 'Bildirimler açıldı',
      'notifications_disabled': 'Bildirimler kapatıldı',
      'theme_settings': 'Tema Ayarları',
      'theme_mode': 'Tema Modu',
      'dark_mode': 'Koyu Tema',
      'light_mode': 'Açık Tema',
      'coming_soon': ' sayfası yakında eklenecek',
      'url_error': 'URL açılamadı',
      'error': 'Bir hata oluştu: ',

      // Actor Details
      'actor_details': 'Oyuncu Detayları',
      'biography': 'Biyografi',
      'birthday': 'Doğum Tarihi',
      'birth_place': 'Doğum Yeri',
      'known_for': 'Tanındığı Alan',
      'movies': 'Filmler',
      'actor_movies': 'Oynadığı Filmler',
      'no_biography': 'Biyografi bilgisi bulunamadı',
      'loading_actor_info': 'Oyuncu bilgileri yükleniyor...',
      'actor_info_error': 'Oyuncu bilgileri yüklenirken hata oluştu',

      // Watch Providers
      'watch_on': 'İzleme Platformları',
      'justwatch_attribution': 'İzleme platformu bilgileri JustWatch tarafından sağlanmaktadır',
      'view_all_options': 'Tüm İzleme Seçeneklerini Gör',

      // Common
      'error_occurred': 'Bir hata oluştu',
      'loading': 'Yükleniyor...',
      'unknown_movie': 'Bilinmeyen Film',
      'privacy_policy': 'Gizlilik Politikası',
    },
    'en': {
      // AppBar & Navigation
      'filmexplore': 'Filmexplore',
      'search': 'Search',
      'calendar': 'Calendar',
      'settings': 'Settings',
      'about': 'About App',

      // Language Selection
      'select_language': 'Select Language',
      'language_subtitle': 'Choose your preferred language to get started',
      'continue': 'Continue',

      // Onboarding
      'onboarding_explore_title': 'Explore Movies',
      'onboarding_explore_desc':
          'Browse a wide collection of the latest movies from around the world. Discover thousands of films in various genres.',
      'onboarding_schedule_title': 'Schedule Your Movies',
      'onboarding_schedule_desc':
          'Add the movie you want to watch and get notified on the date and time you specify.',
      'onboarding_actors_title': 'Actor Information',
      'onboarding_actors_desc':
          'Browse your favorite actors, read their biographies and discover other movies they have appeared in.',
      'onboarding_watch_title': 'Where to Watch',
      'onboarding_watch_desc':
          'Find where you can watch, view movie trailers and see all available platforms.',
      'onboarding_skip': 'Skip',
      'onboarding_next': 'Next',
      'onboarding_previous': 'Previous',
      'onboarding_get_started': 'Get Started',
      'help_and_support': 'Help & Support',
      'app_walkthrough': 'App Walkthrough',
      'walkthrough_confirm': 'Would you like to follow the guide to learn about our app features?',
      'walkthrough_yes': 'Yes, Start',
      'walkthrough_no': 'Cancel',

      // Category Selection
      'select_categories': 'Select Categories',
      'category_subtitle': 'Welcome! Choose categories according to your taste.',
      'loading_categories': 'Loading categories...',
      'select_categories_warning': 'Please select at least one category.',
      'warning': 'Warning',

      // Search
      'search_hint': 'Search movies...',
      'searching': 'Searching...',
      'search_empty_title': 'Type in the search box above to search for movies',
      'no_results': 'No results found for the movie you searched for',
      'try_different': 'Try a different search term',
      'search_error': 'An error occurred while searching',

      // Sections
      'personalized': 'For You',
      'trending': 'Trending Movies',
      'upcoming': 'Upcoming Movies',

      // Genres / Categories
      'action': 'Action',
      'comedy': 'Comedy',
      'crime': 'Crime',
      'documentary': 'Documentary',
      'drama': 'Drama',
      'family': 'Family',
      'fantasy': 'Fantasy',
      'history': 'History',
      'horror': 'Horror',
      'music': 'Music',
      'mystery': 'Mystery',
      'romance': 'Romance',
      'science_fiction': 'Science Fiction',
      'thriller': 'Thriller',
      'war': 'War',
      'western': 'Western',

      // Details Screen
      'release_date': 'Release Date',
      'rating': 'Rating',
      'overview': 'Overview',
      'no_summary': 'No summary information available for this movie.',
      'cast': 'Cast',
      'add_to_calendar': 'Add to Calendar',
      'watch_trailer': 'Watch Trailer',
      'not_found': 'Poster not found',
      'select_time': 'Select Reminder Time',
      'movie_reminder_title': '🎬 Movie Reminder',
      'movie_reminder_body': 'Today is time to watch "{title}"!',
      'reminder_channel_name': 'Movie Reminders',
      'reminder_channel_desc': 'Reminders for movies to watch',
      'notification_permission_required':
          'Notification permission required. Please enable notifications in settings.',

      // Calendar
      'select_date': 'Select watch date',
      'cancel': 'Cancel',
      'ok': 'OK',
      'movie_added': '{title} added to calendar on {date} at {time}',
      'movie_added_success': 'Movie successfully added to calendar!',
      'date_error': 'An error occurred while selecting the date',
      'calendar_title': 'Movie Calendar',
      'movies_loading': 'Loading movies...',
      'no_movies': 'No movies in your calendar',
      'refresh': 'Refresh',
      'clear_all': 'Clear All',
      'all_movies_cleared': 'All movies have been cleared from the calendar!',
      'clear_error': 'An error occurred while clearing movies!',
      'confirm_clear_all': 'Clear All',
      'confirm_clear_message':
          'Are you sure you want to delete all movies from the calendar? This action cannot be undone.',
      'confirm_yes': 'Yes, Clear',
      'confirm_no': 'No',
      'watched': 'Movie marked as watched!',
      'not_watched': 'Movie marked as not watched!',
      'watched_label': 'Watched',
      'production_date': 'Release',
      'january': 'January',
      'february': 'February',
      'march': 'March',
      'april': 'April',
      'may': 'May',
      'june': 'June',
      'july': 'July',
      'august': 'August',
      'september': 'September',
      'october': 'October',
      'november': 'November',
      'december': 'December',

      // Settings
      'language': 'Language',
      'language_setting': 'Language Settings',
      'change_language': 'Change Language',
      'about_description':
          'Filmexplore is a modern movie discovery app designed for cinema lovers.',
      'notifications_settings': 'Notification Settings',
      'enable_notifications': 'Enable Notifications',
      'notifications_enabled': 'Notifications enabled',
      'notifications_disabled': 'Notifications disabled',
      'theme_settings': 'Theme Settings',
      'theme_mode': 'Theme Mode',
      'dark_mode': 'Dark Mode',
      'light_mode': 'Light Mode',
      'coming_soon': ' page will be added soon',
      'url_error': 'Could not open URL',
      'error': 'An error occurred: ',
      // Actor Details
      'actor_details': 'Actor Details',
      'biography': 'Biography',
      'birthday': 'Birthday',
      'birth_place': 'Place of Birth',
      'known_for': 'Known For',
      'movies': 'Movies',
      'actor_movies': 'Movies Appeared In',
      'no_biography': 'No biography available',
      'loading_actor_info': 'Loading actor information...',
      'actor_info_error': 'Error loading actor information',

      // Watch Providers
      'watch_on': 'Watch On',
      'justwatch_attribution': 'Streaming information provided by JustWatch',
      'view_all_options': 'Watch All View Options',

      // Common
      'error_occurred': 'An error occurred',
      'loading': 'Loading...',
      'unknown_movie': 'Unknown Movie',
      'privacy_policy': 'Privacy Policy',
    },
    'es': {
      // AppBar & Navigation
      'filmexplore': 'Filmexplore',
      'search': 'Buscar',
      'calendar': 'Calendario',
      'settings': 'Configuración',
      'about': 'Acerca de',

      // Language Selection
      'select_language': 'Seleccionar Idioma',
      'language_subtitle': 'Elige tu idioma preferido para comenzar',
      'continue': 'Continuar',

      // Onboarding
      'onboarding_explore_title': 'Explorar Películas',
      'onboarding_explore_desc':
          'Explora una amplia colección de las películas más recientes de todo el mundo. Descubre miles de películas en varios géneros.',
      'onboarding_schedule_title': 'Planifica tus Películas',
      'onboarding_schedule_desc':
          'Agrega la película que deseas ver y recibe notificaciones en la fecha y hora que especifiques.',
      'onboarding_actors_title': 'Información de Actores',
      'onboarding_actors_desc':
          'Explora tus actores favoritos, lee sus biografías y descubre otras películas en las que han actuado.',
      'onboarding_watch_title': 'Dónde Ver',
      'onboarding_watch_desc':
          'Encuentra dónde puedes ver, visualiza trailers de películas y ve todas las plataformas disponibles.',
      'onboarding_skip': 'Saltar',
      'onboarding_next': 'Siguiente',
      'onboarding_previous': 'Anterior',
      'onboarding_get_started': 'Comenzar',
      'help_and_support': 'Ayuda y Soporte',
      'app_walkthrough': 'Tutorial de la Aplicación',
      'walkthrough_confirm':
          '¿Deseas seguir la guía para aprender sobre las características de nuestra app?',
      'walkthrough_yes': 'Sí, Comenzar',
      'walkthrough_no': 'Cancelar',

      // Category Selection
      'select_categories': 'Seleccionar Categorías',
      'category_subtitle': '¡Bienvenido! Elige categorías según tu gusto.',
      'loading_categories': 'Cargando categorías...',
      'select_categories_warning': 'Por favor, selecciona al menos una categoría.',
      'warning': 'Advertencia',

      // Search
      'search_hint': 'Buscar películas...',
      'searching': 'Buscando...',
      'search_empty_title': 'Escribe en el cuadro de búsqueda para buscar películas',
      'no_results': 'No se encontraron resultados para la película buscada',
      'try_different': 'Prueba con otro término de búsqueda',
      'search_error': 'Ocurrió un error durante la búsqueda',

      // Sections
      'personalized': 'Para Ti',
      'trending': 'Películas Populares',
      'upcoming': 'Próximas Películas',

      // Genres / Categorías
      'action': 'Acción',
      'comedy': 'Comedia',
      'crime': 'Crimen',
      'documentary': 'Documental',
      'drama': 'Drama',
      'family': 'Familia',
      'fantasy': 'Fantasía',
      'history': 'Historia',
      'horror': 'Terror',
      'music': 'Música',
      'mystery': 'Misterio',
      'romance': 'Romance',
      'science_fiction': 'Ciencia Ficción',
      'thriller': 'Thriller',
      'war': 'Guerra',
      'western': 'Oeste',

      // Details Screen
      'release_date': 'Fecha de Lanzamiento',
      'rating': 'Calificación',
      'overview': 'Resumen',
      'no_summary': 'No hay información de resumen disponible para esta película.',
      'cast': 'Reparto',
      'add_to_calendar': 'Añadir al Calendario',
      'watch_trailer': 'Ver Tráiler',
      'not_found': 'Póster no encontrado',
      'select_time': 'Seleccionar Hora de Recordatorio',
      'movie_reminder_title': '🎬 Recordatorio de Película',
      'movie_reminder_body': '¡Hoy es momento de ver "{title}"!',
      'reminder_channel_name': 'Recordatorios de Películas',
      'reminder_channel_desc': 'Recordatorios para películas para ver',
      'notification_permission_required':
          'Se requiere permiso de notificación. Por favor, habilite las notificaciones en la configuración.',
      // Calendar
      'select_date': 'Selecciona la fecha de visualización',
      'cancel': 'Cancelar',
      'ok': 'Aceptar',
      'movie_added': '{title} añadida al calendario el {date} a las {time}',
      'movie_added_success': '¡Película añadida con éxito al calendario!',
      'date_error': 'Ocurrió un error al seleccionar la fecha',
      'calendar_title': 'Calendario de Películas',
      'movies_loading': 'Cargando películas...',
      'no_movies': 'No hay películas en su calendario',
      'refresh': 'Actualizar',
      'clear_all': 'Limpiar Todo',
      'all_movies_cleared': '¡Todas las películas se han eliminado del calendario!',
      'clear_error': '¡Ocurrió un error al limpiar las películas!',
      'confirm_clear_all': 'Limpiar Todo',
      'confirm_clear_message':
          '¿Está seguro de que desea eliminar todas las películas del calendario? Esta acción no se puede deshacer.',
      'confirm_yes': 'Sí, Limpiar',
      'confirm_no': 'No',
      'watched': '¡Película marcada como vista!',
      'not_watched': '¡Película marcada como no vista!',
      'watched_label': 'Vista',
      'production_date': 'Producción',
      'january': 'Enero',
      'february': 'Febrero',
      'march': 'Marzo',
      'april': 'Abril',
      'may': 'Mayo',
      'june': 'Junio',
      'july': 'Julio',
      'august': 'Agosto',
      'september': 'Septiembre',
      'october': 'Octubre',
      'november': 'Noviembre',
      'december': 'Diciembre',

      // Settings
      'language': 'Idioma',
      'language_setting': 'Configuración de Idioma',
      'change_language': 'Cambiar Idioma',
      'about_description':
          'Filmexplore es una aplicación moderna de descubrimiento de películas diseñada para los amantes del cine.',
      'notifications_settings': 'Configuración de Notificaciones',
      'enable_notifications': 'Habilitar Notificaciones',
      'notifications_enabled': 'Notificaciones habilitadas',
      'notifications_disabled': 'Notificaciones deshabilitadas',
      'theme_settings': 'Configuración de tema',
      'theme_mode': 'Modo de tema',
      'dark_mode': 'Modo oscuro',
      'light_mode': 'Modo claro', 'coming_soon': ' página se añadirá pronto',
      'url_error': 'No se pudo abrir la URL',
      'error': 'Ocurrió un error: ',

      // Actor Details
      'actor_details': 'Detalles del Actor',
      'biography': 'Biografía',
      'birthday': 'Fecha de Nacimiento',
      'birth_place': 'Lugar de Nacimiento',
      'known_for': 'Conocido Por',
      'movies': 'Películas',
      'actor_movies': 'Películas en las que Apareció',
      'no_biography': 'No hay biografía disponible',
      'loading_actor_info': 'Cargando información del actor...',
      'actor_info_error': 'Error al cargar información del actor',

      // Watch Providers
      'watch_on': 'Streaming',
      'justwatch_attribution': 'Información de streaming proporcionada por JustWatch',
      'view_all_options': 'Ver Todas las Opciones de Streaming',

      // Common
      'error_occurred': 'Ocurrió un error',
      'loading': 'Cargando...',
      'unknown_movie': 'Película Desconocida',
      'privacy_policy': 'Política de Privacidad',
    },
    'de': {
      // AppBar & Navigation
      'filmexplore': 'Filmexplore',
      'search': 'Suchen',
      'calendar': 'Kalender',
      'settings': 'Einstellungen',
      'about': 'Über die App',

      // Language Selection
      'select_language': 'Sprache Wählen',
      'language_subtitle': 'Wählen Sie Ihre bevorzugte Sprache, um zu beginnen',
      'continue': 'Weiter',

      // Onboarding
      'onboarding_explore_title': 'Filme Erkunden',
      'onboarding_explore_desc':
          'Stöbern Sie in einer großen Sammlung der neuesten Filme aus der ganzen Welt. Entdecken Sie tausende Filme in verschiedenen Genres.',
      'onboarding_schedule_title': 'Planen Sie Ihre Filme',
      'onboarding_schedule_desc':
          'Fügen Sie den Film hinzu, den Sie ansehen möchten, und erhalten Sie Benachrichtigungen zum angegebenen Datum und Zeit.',
      'onboarding_actors_title': 'Schauspieler Informationen',
      'onboarding_actors_desc':
          'Erkunden Sie Ihre Lieblings-Schauspieler, lesen Sie ihre Biografien und entdecken Sie andere Filme, in denen sie aufgetreten sind.',
      'onboarding_watch_title': 'Wo zu sehen',
      'onboarding_watch_desc':
          'Finden Sie heraus, wo Sie ansehen können, sehen Sie Film-Trailer an und sehen Sie alle verfügbaren Plattformen.',
      'onboarding_skip': 'Überspringen',
      'onboarding_next': 'Nächster',
      'onboarding_previous': 'Vorheriger',
      'onboarding_get_started': 'Anfangen',
      'help_and_support': 'Hilfe und Support',
      'app_walkthrough': 'App-Anleitung',
      'walkthrough_confirm':
          'Möchten Sie der Anleitung folgen, um mehr über die Funktionen unserer App zu erfahren?',
      'walkthrough_yes': 'Ja, Anfangen',
      'walkthrough_no': 'Abbrechen',

      // Category Selection
      'select_categories': 'Kategorien Wählen',
      'category_subtitle': 'Willkommen! Wählen Sie Kategorien nach Ihrem Geschmack.',
      'loading_categories': 'Kategorien werden geladen...',
      'select_categories_warning': 'Bitte wählen Sie mindestens eine Kategorie.',
      'warning': 'Warnung',

      // Search
      'search_hint': 'Filme suchen...',
      'searching': 'Suche läuft...',
      'search_empty_title': 'Geben Sie im Suchfeld oben ein, um nach Filmen zu suchen',
      'no_results': 'Keine Ergebnisse für den gesuchten Film gefunden',
      'try_different': 'Versuchen Sie einen anderen Suchbegriff',
      'search_error': 'Ein Fehler ist während der Suche aufgetreten',

      // Sections
      'personalized': 'Für Sie',
      'trending': 'Aktuelle Filme',
      'upcoming': 'Kommende Filme',

      // Genres / Kategorien
      'action': 'Action',
      'comedy': 'Komödie',
      'crime': 'Verbrechen',
      'documentary': 'Dokumentation',
      'drama': 'Drama',
      'family': 'Familie',
      'fantasy': 'Fantasy',
      'history': 'Geschichte',
      'horror': 'Horror',
      'music': 'Musik',
      'mystery': 'Mysterium',
      'romance': 'Romantik',
      'science_fiction': 'Science Fiction',
      'thriller': 'Thriller',
      'war': 'Krieg',
      'western': 'Western',

      // Details Screen
      'release_date': 'Veröffentlichungsdatum',
      'rating': 'Bewertung',
      'overview': 'Zusammenfassung',
      'no_summary': 'Keine Zusammenfassungsinformationen für diesen Film verfügbar.',
      'cast': 'Besetzung',
      'add_to_calendar': 'Zum Kalender hinzufügen',
      'watch_trailer': 'Trailer ansehen',
      'not_found': 'Poster nicht gefunden',
      'select_time': 'Erinnerungszeit auswählen',
      'movie_reminder_title': '🎬 Film-Erinnerung',
      'movie_reminder_body': 'Heute ist Zeit, "{title}" anzuschauen!',
      'reminder_channel_name': 'Film-Erinnerungen',
      'reminder_channel_desc': 'Erinnerungen für Filme zum Anschauen',
      'notification_permission_required':
          'Benachrichtigungsberechtigung erforderlich. Bitte aktivieren Sie Benachrichtigungen in den Einstellungen.',

      // Calendar
      'select_date': 'Wählen Sie das Anschauen Datum',
      'cancel': 'Abbrechen',
      'ok': 'OK',
      'movie_added': '{title} am {date} um {time} zum Kalender hinzugefügt',
      'movie_added_success': 'Film erfolgreich zum Kalender hinzugefügt!',
      'date_error': 'Ein Fehler ist bei der Datumsauswahl aufgetreten',
      'calendar_title': 'Filmkalender',
      'movies_loading': 'Filme werden geladen...',
      'no_movies': 'Keine Filme in Ihrem Kalender',
      'refresh': 'Aktualisieren',
      'clear_all': 'Alles löschen',
      'all_movies_cleared': 'Alle Filme wurden aus dem Kalender gelöscht!',
      'clear_error': 'Ein Fehler beim Löschen der Filme!',
      'confirm_clear_all': 'Alles löschen',
      'confirm_clear_message':
          'Sind Sie sicher, dass Sie alle Filme aus dem Kalender löschen möchten? Diese Aktion kann nicht rückgängig gemacht werden.',
      'confirm_yes': 'Ja, löschen',
      'confirm_no': 'Nein',
      'watched': 'Film als gesehen markiert!',
      'not_watched': 'Film als nicht gesehen markiert!',
      'watched_label': 'Gesehen',
      'production_date': 'Produktion',
      'january': 'Januar',
      'february': 'Februar',
      'march': 'März',
      'april': 'April',
      'may': 'Mai',
      'june': 'Juni',
      'july': 'Juli',
      'august': 'August',
      'september': 'September',
      'october': 'Oktober',
      'november': 'November',
      'december': 'Dezember',

      // Settings
      'language': 'Sprache',
      'language_setting': 'Spracheinstellungen',
      'change_language': 'Sprache ändern',
      'about_description':
          'Filmexplore ist eine moderne Filmerkennungs-App, die für Filmliebhaber entwickelt wurde.',
      'notifications_settings': 'Benachrichtigungseinstellungen',
      'enable_notifications': 'Benachrichtigungen aktivieren',
      'notifications_enabled': 'Benachrichtigungen aktiviert',
      'notifications_disabled': 'Benachrichtigungen deaktiviert',
      'theme_settings': 'Design-Einstellungen',
      'theme_mode': 'Design-Modus',
      'dark_mode': 'Dunkler Modus',
      'light_mode': 'Heller Modus',
      'coming_soon': ' Seite wird bald hinzugefügt',
      'url_error': 'URL konnte nicht geöffnet werden',
      'error': 'Ein Fehler ist aufgetreten: ',
      // Actor Details
      'actor_details': 'Schauspieler Details',
      'biography': 'Biographie',
      'birthday': 'Geburtstag',
      'birth_place': 'Geburtsort',
      'known_for': 'Bekannt Für',
      'movies': 'Filme',
      'actor_movies': 'Filme in denen er/sie mitwirkte',
      'no_biography': 'Keine Biographie verfügbar',
      'loading_actor_info': 'Lade Schauspieler-Informationen...',
      'actor_info_error': 'Fehler beim Laden der Schauspieler-Informationen',

      // Watch Providers
      'watch_on': 'Streaming',
      'justwatch_attribution': 'Streaming-Informationen bereitgestellt von JustWatch',
      'view_all_options': 'Alle Streaming-Optionen Anzeigen',

      // Common
      'error_occurred': 'Ein Fehler ist aufgetreten',
      'loading': 'Lädt...',
      'unknown_movie': 'Unbekannter Film',
      'privacy_policy': 'Datenschutzrichtlinie',
    },
    'fr': {
      // AppBar & Navigation
      'filmexplore': 'Filmexplore',
      'search': 'Recherche',
      'calendar': 'Calendrier',
      'settings': 'Paramètres',
      'about': 'À propos',

      // Language Selection
      'select_language': 'Sélectionner la Langue',
      'language_subtitle': 'Choisissez votre langue préférée pour commencer',
      'continue': 'Continuer',

      // Onboarding
      'onboarding_explore_title': 'Explorez les Films',
      'onboarding_explore_desc':
          'Parcourez une large collection des films les plus récents du monde entier. Découvrez des milliers de films dans divers genres.',
      'onboarding_schedule_title': 'Planifiez vos Films',
      'onboarding_schedule_desc':
          'Ajoutez le film que vous souhaitez regarder et recevez des notifications à la date et heure que vous spécifiez.',
      'onboarding_actors_title': 'Informations sur les Acteurs',
      'onboarding_actors_desc':
          'Explorez vos acteurs préférés, lisez leurs biographies et découvrez d\'autres films dans lesquels ils ont joué.',
      'onboarding_watch_title': 'Où Regarder',
      'onboarding_watch_desc':
          'Trouvez où vous pouvez regarder, visualisez les bandes-annonces des films et consultez toutes les plateformes disponibles.',
      'onboarding_skip': 'Passer',
      'onboarding_next': 'Suivant',
      'onboarding_previous': 'Précédent',
      'onboarding_get_started': 'Commencer',
      'help_and_support': 'Aide et Support',
      'app_walkthrough': 'Guide de l\'Application',
      'walkthrough_confirm':
          'Souhaitez-vous suivre le guide pour en savoir plus sur les fonctionnalités de notre application?',
      'walkthrough_yes': 'Oui, Commencer',
      'walkthrough_no': 'Annuler',

      // Category Selection
      'select_categories': 'Sélectionner les Catégories',
      'category_subtitle': 'Bienvenue! Choisissez les catégories selon votre goût.',
      'loading_categories': 'Chargement des catégories...',
      'select_categories_warning': 'Veuillez sélectionner au moins une catégorie.',
      'warning': 'Avertissement',

      // Search
      'search_hint': 'Rechercher des films...',
      'searching': 'Recherche en cours...',
      'search_empty_title': 'Tapez dans la barre de recherche ci-dessus pour rechercher des films',
      'no_results': 'Aucun résultat trouvé pour le film recherché',
      'try_different': 'Essayez un terme de recherche différent',
      'search_error': 'Une erreur s\'est produite lors de la recherche',

      // Sections
      'personalized': 'Pour Vous',
      'trending': 'Films Populaires',
      'upcoming': 'Films à Venir',

      // Genres / Catégories
      'action': 'Action',
      'comedy': 'Comédie',
      'crime': 'Crime',
      'documentary': 'Documentaire',
      'drama': 'Drame',
      'family': 'Famille',
      'fantasy': 'Fantaisie',
      'history': 'Histoire',
      'horror': 'Horreur',
      'music': 'Musique',
      'mystery': 'Mystère',
      'romance': 'Romance',
      'science_fiction': 'Science-Fiction',
      'thriller': 'Thriller',
      'war': 'Guerre',
      'western': 'Western',

      // Details Screen
      'release_date': 'Date de Sortie',
      'rating': 'Note',
      'overview': 'Résumé',
      'no_summary': 'Aucune information de résumé disponible pour ce film.',
      'cast': 'Distribution',
      'add_to_calendar': 'Ajouter au Calendrier',
      'watch_trailer': 'Voir la Bande-annonce',
      'not_found': 'Affiche non trouvée',
      'select_time': 'Sélectionner l’heure du rappel',
      'movie_reminder_title': '🎬 Rappel de Film',
      'movie_reminder_body': 'Aujourd’hui, c’est l’heure de regarder "{title}"!',
      'reminder_channel_name': 'Rappels de Films',
      'reminder_channel_desc': 'Rappels pour les films à regarder',
      'notification_permission_required':
          'Autorisation de notification requise. Veuillez activer les notifications dans les paramètres.',
      // Calendar
      'select_date': 'Sélectionnez la date de visionnage',
      'cancel': 'Annuler',
      'ok': 'OK',
      'movie_added': '{title} ajouté au calendrier le {date} à {time}',
      'movie_added_success': 'Film ajouté avec succès au calendrier!',
      'date_error': 'Une erreur s\'est produite lors de la sélection de la date',
      'calendar_title': 'Calendrier des Films',
      'movies_loading': 'Chargement des films...',
      'no_movies': 'Aucun film dans votre calendrier',
      'refresh': 'Actualiser',
      'clear_all': 'Tout Effacer',
      'all_movies_cleared': 'Tous les films ont été supprimés du calendrier!',
      'clear_error': 'Une erreur s\'est produite lors du nettoyage des films!',
      'confirm_clear_all': 'Tout Effacer',
      'confirm_clear_message':
          'Êtes-vous sûr de vouloir supprimer tous les films du calendrier? Cette action ne peut pas être annulée.',
      'confirm_yes': 'Oui, Effacer',
      'confirm_no': 'Non',
      'watched': 'Film marqué comme regardé!',
      'not_watched': 'Film marqué comme non regardé!',
      'watched_label': 'Vu',
      'production_date': 'Production',
      'january': 'Janvier',
      'february': 'Février',
      'march': 'Mars',
      'april': 'Avril',
      'may': 'Mai',
      'june': 'Juin',
      'july': 'Juillet',
      'august': 'Août',
      'september': 'Septembre',
      'october': 'Octobre',
      'november': 'Novembre',
      'december': 'Décembre',

      // Settings
      'language': 'Langue',
      'language_setting': 'Paramètres de Langue',
      'change_language': 'Changer la Langue',
      'about_description':
          'Filmexplore est une application moderne de découverte de films conçue pour les amateurs de cinéma.',
      'notifications_settings': 'Paramètres de Notification',
      'enable_notifications': 'Activer les Notifications',
      'notifications_enabled': 'Notifications activées',
      'notifications_disabled': 'Notifications désactivées',
      'theme_settings': 'Paramètres de thème',
      'theme_mode': 'Mode de thème',
      'dark_mode': 'Mode sombre',
      'light_mode': 'Mode clair',
      'coming_soon': ' page sera ajoutée bientôt',
      'url_error': 'Impossible d\'ouvrir l\'URL',
      'error': 'Une erreur s\'est produite : ',

      // Actor Details
      'actor_details': 'Détails de l\'Acteur',
      'biography': 'Biographie',
      'birthday': 'Date de Naissance',
      'birth_place': 'Lieu de Naissance',
      'known_for': 'Connu Pour',
      'movies': 'Films',
      'actor_movies': 'Films dans lesquels il/elle a joué',
      'no_biography': 'Aucune biographie disponible',
      'loading_actor_info': 'Chargement des informations de l\'acteur...',
      'actor_info_error': 'Erreur lors du chargement des informations de l\'acteur',

      // Watch Providers
      'watch_on': 'Streaming',
      'justwatch_attribution': 'Informations de streaming fournies par JustWatch',
      'view_all_options': 'Voir Toutes les Options de Streaming',

      // Common
      'error_occurred': 'Une erreur s\'est produite',
      'loading': 'Chargement...',
      'unknown_movie': 'Film Inconnu',
      'privacy_policy': 'Politique de Confidentialité',
    },
    'ru': {
      // AppBar & Navigation
      'filmexplore': 'Filmexplore',
      'search': 'Поиск',
      'calendar': 'Календарь',
      'settings': 'Настройки',
      'about': 'О приложении',

      // Language Selection
      'select_language': 'Выберите Язык',
      'language_subtitle': 'Выберите предпочитаемый язык для начала работы',
      'continue': 'Продолжить',

      // Onboarding
      'onboarding_explore_title': 'Исследуйте Фильмы',
      'onboarding_explore_desc':
          'Просмотрите широкую коллекцию последних фильмов со всего мира. Откройте тысячи фильмов в разных жанрах.',
      'onboarding_schedule_title': 'Планируйте Ваши Фильмы',
      'onboarding_schedule_desc':
          'Добавьте фильм, который вы хотите смотреть, и получайте уведомления в указанную вами дату и время.',
      'onboarding_actors_title': 'Информация об Актерах',
      'onboarding_actors_desc':
          'Изучайте своих любимых актеров, читайте их биографии и открывайте другие фильмы, в которых они снимались.',
      'onboarding_watch_title': 'Где Смотреть',
      'onboarding_watch_desc':
          'Найдите, где можно смотреть, посмотрите трейлеры фильмов и ознакомьтесь со всеми доступными платформами.',
      'onboarding_skip': 'Пропустить',
      'onboarding_next': 'Далее',
      'onboarding_previous': 'Назад',
      'onboarding_get_started': 'Начать',
      'help_and_support': 'Помощь и Поддержка',
      'app_walkthrough': 'Руководство Приложения',
      'walkthrough_confirm':
          'Хотите ли вы следовать руководству, чтобы узнать о возможностях нашего приложения?',
      'walkthrough_yes': 'Да, Начать',
      'walkthrough_no': 'Отмена',

      // Category Selection
      'select_categories': 'Выберите Категории',
      'category_subtitle': 'Добро пожаловать! Выберите категории по своему вкусу.',
      'loading_categories': 'Загрузка категорий...',
      'select_categories_warning': 'Пожалуйста, выберите хотя бы одну категорию.',
      'warning': 'Предупреждение',

      // Search
      'search_hint': 'Поиск фильмов...',
      'searching': 'Поиск...',
      'search_empty_title': 'Введите текст в поле поиска выше для поиска фильмов',
      'no_results': 'Результаты для искомого фильма не найдены',
      'try_different': 'Попробуйте другой поисковый запрос',
      'search_error': 'Произошла ошибка при поиске',

      // Sections
      'personalized': 'Для Вас',
      'trending': 'Популярные Фильмы',
      'upcoming': 'Скоро в Прокате',

      // Genres / Категории
      'action': 'Боевик',
      'comedy': 'Комедия',
      'crime': 'Криминал',
      'documentary': 'Документальный',
      'drama': 'Драма',
      'family': 'Семейный',
      'fantasy': 'Фэнтези',
      'history': 'История',
      'horror': 'Ужасы',
      'music': 'Музыка',
      'mystery': 'Мистика',
      'romance': 'Романтика',
      'science_fiction': 'Научная Фантастика',
      'thriller': 'Триллер',
      'war': 'Война',
      'western': 'Вестерн',

      // Details Screen
      'release_date': 'Дата Выхода',
      'rating': 'Рейтинг',
      'overview': 'Обзор',
      'no_summary': 'Информация о содержании для этого фильма недоступна.',
      'cast': 'Актёры',
      'add_to_calendar': 'Добавить в Календарь',
      'watch_trailer': 'Смотреть трейлер',
      'not_found': 'Постер не найден',
      'select_time': 'Выберите время напоминания',
      'movie_reminder_title': '🎬 Напоминание о Фильме',
      'movie_reminder_body': 'Сегодня время смотреть "{title}"!',
      'reminder_channel_name': 'Напоминания о Фильмах',
      'reminder_channel_desc': 'Напоминания для фильмов для просмотра',
      'notification_permission_required':
          'Требуется разрешение на уведомления. Пожалуйста, включите уведомления в настройках.',
      // Calendar
      'select_date': 'Выберите дату просмотра',
      'cancel': 'Отмена',
      'ok': 'OK',
      'movie_added': '{title} добавлен в календарь на {date} в {time}',
      'movie_added_success': 'Фильм успешно добавлен в календарь!',
      'date_error': 'Произошла ошибка при выборе даты',
      'calendar_title': 'Календарь Фильмов',
      'movies_loading': 'Загрузка фильмов...',
      'no_movies': 'В вашем календаре нет фильмов',
      'refresh': 'Обновить',
      'clear_all': 'Очистить Все',
      'all_movies_cleared': 'Все фильмы были удалены из календаря!',
      'clear_error': 'Произошла ошибка при удалении фильмов!',
      'confirm_clear_all': 'Очистить Все',
      'confirm_clear_message':
          'Вы уверены, что хотите удалить все фильмы из календаря? Это действие нельзя отменить.',
      'confirm_yes': 'Да, Очистить',
      'confirm_no': 'Нет',
      'watched': 'Фильм отмечен как просмотренный!',
      'not_watched': 'Фильм отмечен как не просмотренный!',
      'watched_label': 'Просмотрено',
      'production_date': 'Выпуск',
      'january': 'Январь',
      'february': 'Февраль',
      'march': 'Март',
      'april': 'Апрель',
      'may': 'Май',
      'june': 'Июнь',
      'july': 'Июль',
      'august': 'Август',
      'september': 'Сентябрь',
      'october': 'Октябрь',
      'november': 'Ноябрь',
      'december': 'Декабрь',

      // Settings
      'language': 'Язык',
      'language_setting': 'Настройки Языка',
      'change_language': 'Изменить Язык',
      'about_description':
          'Filmexplore - это современное приложение для поиска фильмов, созданное для любителей кино.',
      'notifications_settings': 'Настройки Уведомлений',
      'enable_notifications': 'Включить Уведомления',
      'notifications_enabled': 'Уведомления включены',
      'notifications_disabled': 'Уведомления отключены',
      'theme_settings': 'Настройки темы',
      'theme_mode': 'Режим темы',
      'dark_mode': 'Темный режим',
      'light_mode': 'Светлый режим',
      'coming_soon': ' страница будет добавлена в ближайшее время',
      'url_error': 'Не удалось открыть URL',
      'error': 'Произошла ошибка: ',

      // Actor Details
      'actor_details': 'Детали Актера',
      'biography': 'Биография',
      'birthday': 'Дата Рождения',
      'birth_place': 'Место Рождения',
      'known_for': 'Известен За',
      'movies': 'Фильмы',
      'actor_movies': 'Фильмы с участием',
      'no_biography': 'Биография недоступна',
      'loading_actor_info': 'Загрузка информации об актере...',
      'actor_info_error': 'Ошибка загрузки информации об актере',

      // Watch Providers
      'watch_on': 'Стриминг',
      'justwatch_attribution': 'Информация о стриминге предоставлена JustWatch',
      'view_all_options': 'Смотреть Все Варианты Стриминга',

      // Common
      'error_occurred': 'Произошла ошибка',
      'loading': 'Загрузка...',
      'unknown_movie': 'Неизвестный Фильм',
      'privacy_policy': 'Политика Конфиденциальности',
    },
    'it': {
      // AppBar & Navigation
      'filmexplore': 'Filmexplore',
      'search': 'Cerca',
      'calendar': 'Calendario',
      'settings': 'Impostazioni',
      'about': 'Informazioni',

      // Language Selection
      'select_language': 'Seleziona Lingua',
      'language_subtitle': 'Scegli la tua lingua preferita per iniziare',
      'continue': 'Continua',

      // Onboarding
      'onboarding_explore_title': 'Esplora Film',
      'onboarding_explore_desc':
          'Sfoglia un\'ampia collezione dei film più recenti da tutto il mondo. Scopri migliaia di film in vari generi.',
      'onboarding_schedule_title': 'Pianifica i tuoi Film',
      'onboarding_schedule_desc':
          'Aggiungi il film che desideri guardare e ricevi notifiche alla data e ora specificate.',
      'onboarding_actors_title': 'Informazioni sugli Attori',
      'onboarding_actors_desc':
          'Esplora i tuoi attori preferiti, leggi le loro biografie e scopri altri film in cui hanno recitato.',
      'onboarding_watch_title': 'Dove Guardare',
      'onboarding_watch_desc':
          'Scopri dove puoi guardare, visualizza i trailer dei film e consulta tutte le piattaforme disponibili.',
      'onboarding_skip': 'Salta',
      'onboarding_next': 'Avanti',
      'onboarding_previous': 'Indietro',
      'onboarding_get_started': 'Inizia',
      'help_and_support': 'Aiuto e Supporto',
      'app_walkthrough': 'Guida dell\'Applicazione',
      'walkthrough_confirm':
          'Desideri seguire la guida per conoscere le funzionalità della nostra app?',
      'walkthrough_yes': 'Sì, Inizia',
      'walkthrough_no': 'Annulla',

      // Category Selection
      'select_categories': 'Seleziona Categorie',
      'category_subtitle': 'Benvenuto! Scegli le categorie secondo i tuoi gusti.',
      'loading_categories': 'Caricamento categorie...',
      'select_categories_warning': 'Si prega di selezionare almeno una categoria.',
      'warning': 'Avviso',

      // Search
      'search_hint': 'Cerca film...',
      'searching': 'Ricerca in corso...',
      'search_empty_title': 'Digita nella casella di ricerca sopra per cercare film',
      'no_results': 'Nessun risultato trovato per il film cercato',
      'try_different': 'Prova con un termine di ricerca diverso',
      'search_error': 'Si è verificato un errore durante la ricerca',

      // Sections
      'personalized': 'Per Te',
      'trending': 'Film di Tendenza',
      'upcoming': 'Film in Arrivo',

      // Genres / Categorie
      'action': 'Azione',
      'comedy': 'Commedia',
      'crime': 'Crime',
      'documentary': 'Documentario',
      'drama': 'Drammatico',
      'family': 'Famiglia',
      'fantasy': 'Fantasy',
      'history': 'Storico',
      'horror': 'Horror',
      'music': 'Musica',
      'mystery': 'Mistero',
      'romance': 'Romantico',
      'science_fiction': 'Fantascienza',
      'thriller': 'Thriller',
      'war': 'Guerra',
      'western': 'Western',

      // Details Screen
      'release_date': 'Data di Uscita',
      'rating': 'Valutazione',
      'overview': 'Trama',
      'no_summary': 'Nessuna informazione sulla trama disponibile per questo film.',
      'cast': 'Cast',
      'add_to_calendar': 'Aggiungi al Calendario',
      'watch_trailer': 'Guarda il Trailer',
      'not_found': 'Poster non trovato',
      'select_time': 'Seleziona Ora Promemoria',
      'movie_reminder_title': '🎬 Promemoria Film',
      'movie_reminder_body': 'Oggi è il momento di guardare "{title}"!',
      'reminder_channel_name': 'Promemoria Film',
      'reminder_channel_desc': 'Promemoria per film da guardare',
      'notification_permission_required':
          'Autorizzazione notifica richiesta. Si prega di abilitare le notifiche nelle impostazioni.',

      // Calendar
      'select_date': 'Seleziona la data di visione',
      'cancel': 'Annulla',
      'ok': 'OK',
      'movie_added': '{title} aggiunto al calendario il {date} alle {time}',
      'movie_added_success': 'Film aggiunto con successo al calendario!',
      'date_error': 'Si è verificato un errore durante la selezione della data',
      'calendar_title': 'Calendario Film',
      'movies_loading': 'Caricamento film...',
      'no_movies': 'Nessun film nel tuo calendario',
      'refresh': 'Aggiorna',
      'clear_all': 'Cancella Tutto',
      'all_movies_cleared': 'Tutti i film sono stati rimossi dal calendario!',
      'clear_error': 'Si è verificato un errore durante la cancellazione dei film!',
      'confirm_clear_all': 'Cancella Tutto',
      'confirm_clear_message':
          'Sei sicuro di voler eliminare tutti i film dal calendario? Questa azione non può essere annullata.',
      'confirm_yes': 'Sì, Cancella',
      'confirm_no': 'No',
      'watched': 'Film segnato come visto!',
      'not_watched': 'Film segnato come non visto!',
      'watched_label': 'Visto',
      'production_date': 'Produzione',
      'january': 'Gennaio',
      'february': 'Febbraio',
      'march': 'Marzo',
      'april': 'Aprile',
      'may': 'Maggio',
      'june': 'Giugno',
      'july': 'Luglio',
      'august': 'Agosto',
      'september': 'Settembre',
      'october': 'Ottobre',
      'november': 'Novembre',
      'december': 'Dicembre',

      // Settings
      'language': 'Lingua',
      'language_setting': 'Impostazioni Lingua',
      'change_language': 'Cambia Lingua',
      'about_description':
          'Filmexplore è un\'app moderna per la scoperta di film progettata per gli amanti del cinema.',
      'notifications_settings': 'Impostazioni Notifiche',
      'enable_notifications': 'Abilita Notifiche',
      'notifications_enabled': 'Notifiche abilitate',
      'notifications_disabled': 'Notifiche disabilitate',
      'theme_settings': 'Impostazioni tema',
      'theme_mode': 'Modalità tema',
      'dark_mode': 'Modalità scura',
      'light_mode': 'Modalità chiara',
      'coming_soon': ' pagina sarà aggiunta presto',
      'url_error': 'Impossibile aprire l\'URL',
      'error': 'Si è verificato un errore: ',
      // Actor Details
      'actor_details': 'Dettagli dell\'Attore',
      'biography': 'Biografia',
      'birthday': 'Data di Nascita',
      'birth_place': 'Luogo di Nascita',
      'known_for': 'Conosciuto Per',
      'movies': 'Film',
      'actor_movies': 'Film in cui è apparso/a',
      'no_biography': 'Nessuna biografia disponibile',
      'loading_actor_info': 'Caricamento informazioni attore...',
      'actor_info_error': 'Errore nel caricamento delle informazioni dell\'attore',

      // Watch Providers
      'watch_on': 'Streaming',
      'justwatch_attribution': 'Informazioni di streaming fornite da JustWatch',
      'view_all_options': 'Visualizza Tutte le Opzioni di Streaming',

      // Common
      'error_occurred': 'Si è verificato un errore',
      'loading': 'Caricamento...',
      'unknown_movie': 'Film Sconosciuto',
      'privacy_policy': 'Informativa sulla Privacy',
    },
  };

  /// Belirtilen dile göre string'i getirir
  static String translate(String key, {String languageCode = 'tr'}) {
    return _localizedValues[languageCode]?[key] ?? _localizedValues['en']?[key] ?? key;
  }

  /// Tüm dillerin map'ini getirir
  static Map<String, String> getLanguageStrings(String languageCode) {
    return _localizedValues[languageCode] ?? _localizedValues['en'] ?? {};
  }
}
