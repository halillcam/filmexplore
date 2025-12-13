// Desteklenen Diller
enum AppLanguage { turkish, english, spanish, german, french }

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
      'add_to_calendar': 'Takvime Ekle',
      'not_found': 'Poster bulunamadı',

      // Calendar
      'select_date': 'İzleme tarihi seçin',
      'cancel': 'İptal',
      'ok': 'Tamam',
      'movie_added': ' filmi tarihine eklendi ve kaydedildi',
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
      'coming_soon': ' sayfası yakında eklenecek',
      'url_error': 'URL açılamadı',
      'error': 'Bir hata oluştu: ',

      // Common
      'error_occurred': 'Bir hata oluştu',
      'loading': 'Yükleniyor...',
      'unknown_movie': 'Bilinmeyen Film',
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
      'add_to_calendar': 'Add to Calendar',
      'not_found': 'Poster not found',

      // Calendar
      'select_date': 'Select watch date',
      'cancel': 'Cancel',
      'ok': 'OK',
      'movie_added': ' movie added and saved to',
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
      'coming_soon': ' page will be added soon',
      'url_error': 'Could not open URL',
      'error': 'An error occurred: ',

      // Common
      'error_occurred': 'An error occurred',
      'loading': 'Loading...',
      'unknown_movie': 'Unknown Movie',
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
      'add_to_calendar': 'Añadir al Calendario',
      'not_found': 'Póster no encontrado',

      // Calendar
      'select_date': 'Selecciona la fecha de visualización',
      'cancel': 'Cancelar',
      'ok': 'Aceptar',
      'movie_added': ' película añadida y guardada en',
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
      'coming_soon': ' página se añadirá pronto',
      'url_error': 'No se pudo abrir la URL',
      'error': 'Ocurrió un error: ',

      // Common
      'error_occurred': 'Ocurrió un error',
      'loading': 'Cargando...',
      'unknown_movie': 'Película Desconocida',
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
      'add_to_calendar': 'Zum Kalender hinzufügen',
      'not_found': 'Poster nicht gefunden',

      // Calendar
      'select_date': 'Wählen Sie das Anschauen Datum',
      'cancel': 'Abbrechen',
      'ok': 'OK',
      'movie_added': ' Film hinzugefügt und gespeichert in',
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
      'coming_soon': ' Seite wird bald hinzugefügt',
      'url_error': 'URL konnte nicht geöffnet werden',
      'error': 'Ein Fehler ist aufgetreten: ',

      // Common
      'error_occurred': 'Ein Fehler ist aufgetreten',
      'loading': 'Lädt...',
      'unknown_movie': 'Unbekannter Film',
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
      'add_to_calendar': 'Ajouter au Calendrier',
      'not_found': 'Affiche non trouvée',

      // Calendar
      'select_date': 'Sélectionnez la date de visionnage',
      'cancel': 'Annuler',
      'ok': 'OK',
      'movie_added': ' film ajouté et enregistré le',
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
      'coming_soon': ' page sera ajoutée bientôt',
      'url_error': 'Impossible d\'ouvrir l\'URL',
      'error': 'Une erreur s\'est produite : ',

      // Common
      'error_occurred': 'Une erreur s\'est produite',
      'loading': 'Chargement...',
      'unknown_movie': 'Film Inconnu',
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
