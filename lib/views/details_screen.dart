import 'package:filmexplore/colors.dart';
import 'package:filmexplore/models/movie.dart';
import 'package:filmexplore/api/api.dart';
import 'package:filmexplore/controllers/localization_controller.dart';
import 'package:filmexplore/controllers/theme_controller.dart';
import 'package:filmexplore/controllers/ad_controller.dart';
import 'package:filmexplore/services/local_notification_service.dart';
import 'package:filmexplore/Services/notification_preference_service.dart';
import 'package:filmexplore/views/calendar_view.dart';
import 'package:filmexplore/widgets/constant.dart';
import 'package:filmexplore/widgets/actor_details_dialog.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key, required this.movie});

  final Movie movie;

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  late Movie _movie;
  late LocalizationController _localizationController;
  late AdController _adController;

  Movie get movie => _movie;

  @override
  void initState() {
    super.initState();
    _movie = widget.movie;
    try {
      _localizationController = Get.find<LocalizationController>();
      ever(_localizationController.currentLanguageCode, (_) {
        _fetchMovieDetails();
      });
    } catch (e) {
      // LocalizationController bulunamadı
    }

    // AdController'ı initialize et
    try {
      _adController = Get.find<AdController>();
    } catch (e) {
      _adController = Get.put(AdController());
    }

    // Detay sayfası ziyaret sayacını artır
    _adController.incrementDetailPageVisit();

    _fetchMovieDetails();
  }

  Future<void> _fetchMovieDetails() async {
    if (_movie.id == null) return;
    try {
      final updatedMovie = await Api().getMovieDetails(_movie.id!);
      if (updatedMovie != null && mounted) {
        setState(() {
          // Null olmayan alanları güncelle, null olanları eski değerlerle koru
          _movie = Movie(
            id: updatedMovie.id ?? _movie.id,
            title: updatedMovie.title ?? _movie.title,
            backDropPath: updatedMovie.backDropPath ?? _movie.backDropPath,
            originalTitle: updatedMovie.originalTitle ?? _movie.originalTitle,
            overview: updatedMovie.overview ?? _movie.overview,
            posterPath: updatedMovie.posterPath ?? _movie.posterPath,
            releaseDate: updatedMovie.releaseDate ?? _movie.releaseDate,
            voteAverage: updatedMovie.voteAverage ?? _movie.voteAverage,
            adult: updatedMovie.adult ?? _movie.adult,
            genreIds: updatedMovie.genreIds ?? _movie.genreIds,
            trailerKey: updatedMovie.trailerKey,
            cast: updatedMovie.cast,
            watchProviders: updatedMovie.watchProviders,
          );
        });
      }
    } catch (e) {
      // Film detayları alınamadı
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              ProjectColors.scaffoldBgColor,
              ProjectColors.surface,
              ProjectColors.surfaceHigh,
            ],
          ),
        ),
        child: _buildBody(context),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      title: Text(
        "${movie.title}",
        style: GoogleFonts.plusJakartaSans(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: ProjectColors.textPrimary,
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CalendarView()),
            );
          },
          icon: Icon(Icons.calendar_month_outlined, color: ProjectColors.textPrimary),
        ),
      ],
      backgroundColor: ProjectColors.surface,
      elevation: 0.5,
      leading: IconButton(
        icon: Icon(Icons.arrow_back_ios, color: ProjectColors.textPrimary),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return CustomScrollView(
      slivers: [
        _buildPosterSection(),
        _buildContentSection(context),
      ],
    );
  }

  Widget _buildPosterSection() {
    return SliverAppBar.large(
      backgroundColor: ProjectColors.scaffoldBgColor,
      expandedHeight: 500,
      pinned: true,
      floating: false,
      leading: SizedBox.shrink(),
      flexibleSpace: FlexibleSpaceBar(
        background: _buildPosterImage(),
      ),
    );
  }

  Widget _buildPosterImage() {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.circular(24),
        bottomRight: Radius.circular(24),
      ),
      child: movie.posterPath != null
          ? Image.network(
              "${Constant.imagePath}${movie.posterPath}",
              filterQuality: FilterQuality.high,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => _buildPosterPlaceholder(),
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return _buildLoadingPlaceholder();
              },
            )
          : _buildPosterPlaceholder(),
    );
  }

  Widget _buildPosterPlaceholder() {
    return Container(
      color: ProjectColors.surfaceHigh,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.movie, size: 64, color: Colors.white54),
            SizedBox(height: 8),
            Text(
              'Poster bulunamadı',
              style: TextStyle(color: Colors.white54),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingPlaceholder() {
    return Container(
      color: Colors.grey[800],
      child: Center(
        child: CircularProgressIndicator(color: Colors.white54),
      ),
    );
  }

  Widget _buildContentSection(BuildContext context) {
    final localizationController = Get.find<LocalizationController>();
    return SliverToBoxAdapter(
      child: Obx(() => Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildMovieTitle(),
                SizedBox(height: 16),
                _buildMovieStats(),
                // Trailer buttonü stats'ların altında ortalanmış
                if (_movie.trailerKey != null) ...[
                  SizedBox(height: 16),
                  _buildTrailerButton(localizationController),
                ],
                SizedBox(height: 24),
                // Özet bölümü - sadece overview varsa göster
                if (_movie.overview != null && _movie.overview!.trim().isNotEmpty) ...[
                  _buildOverviewSection(),
                  SizedBox(height: 24),
                ],
                // Oyuncu kadrosu bölümü
                if (_movie.cast != null && _movie.cast!.isNotEmpty) ...[
                  _buildCastSection(localizationController),
                  SizedBox(height: 24),
                ],
                // Watch Providers bölümü
                if (_movie.watchProviders != null) ...[
                  _buildWatchProvidersSection(localizationController),
                  SizedBox(height: 24),
                ],
                Center(
                  child: Obx(() {
                    final themeController = Get.find<ThemeController>();
                    final isDark = themeController.isDarkMode.value;
                    return ElevatedButton.icon(
                      onPressed: () => _showDatePicker(context),
                      icon: Icon(Icons.calendar_today,
                          color: isDark ? Colors.white : ProjectColors.textPrimary),
                      label: Text(
                        localizationController.translate('add_to_calendar'),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: isDark ? Colors.white : ProjectColors.textPrimary,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDark ? ProjectColors.primary : ProjectColors.surfaceHigh,
                        foregroundColor: isDark ? Colors.white : ProjectColors.textPrimary,
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(color: ProjectColors.border, width: 1.5),
                        ),
                        elevation: 2,
                        shadowColor: ProjectColors.textSecondary.withOpacity(0.2),
                      ),
                    );
                  }),
                ),
              ],
            ),
          )),
    );
  }

  Widget _buildMovieTitle() {
    final localizationController = Get.find<LocalizationController>();
    return Text(
      movie.title ?? localizationController.translate('unknown_movie'),
      style: GoogleFonts.plusJakartaSans(
        fontSize: 28,
        fontWeight: FontWeight.w800,
        color: ProjectColors.textPrimary,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildMovieStats() {
    final localizationController = Get.find<LocalizationController>();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        if (movie.releaseDate != null)
          _buildStatCard(
              localizationController.translate('release_date'), _formatDate(movie.releaseDate!)),
        if (movie.voteAverage != null) _buildRatingCard(localizationController),
      ],
    );
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return "${date.day}/${date.month}/${date.year}";
    } catch (e) {
      return dateString;
    }
  }

  Widget _buildStatCard(String label, String value) {
    return Flexible(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [ProjectColors.surfaceHigh, ProjectColors.surface],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: ProjectColors.border, width: 1.2),
          boxShadow: const [
            BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 2)),
          ],
        ),
        child: Column(
          children: [
            Text(
              label,
              style: GoogleFonts.roboto(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: ProjectColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: GoogleFonts.roboto(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: ProjectColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRatingCard(LocalizationController localizationController) {
    return Flexible(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(color: _getRatingColor(movie.voteAverage!)),
          borderRadius: BorderRadius.circular(12),
          color: _getRatingColor(movie.voteAverage!).withValues(alpha: 0.15),
          boxShadow: [
            BoxShadow(
              color: _getRatingColor(movie.voteAverage!).withValues(alpha: 0.18),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(
              localizationController.translate('rating'),
              style: GoogleFonts.roboto(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: ProjectColors.textSecondary,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.star, color: ProjectColors.ratingColor, size: 16),
                const SizedBox(width: 4),
                Text(
                  "${movie.voteAverage!.toStringAsFixed(1)}/10",
                  style: GoogleFonts.roboto(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: ProjectColors.textPrimary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOverviewSection() {
    final localizationController = Get.find<LocalizationController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          localizationController.translate('overview'),
          style: GoogleFonts.plusJakartaSans(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: ProjectColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Divider(color: ProjectColors.border),
        const SizedBox(height: 16),
        Text(
          movie.overview!,
          style: GoogleFonts.roboto(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: ProjectColors.textSecondary,
            height: 1.5,
          ),
          textAlign: TextAlign.justify,
        ),
      ],
    );
  }

  Color _getRatingColor(double rating) {
    if (rating >= 7.5) return ProjectColors.success;
    if (rating >= 6.0) return ProjectColors.warning;
    return ProjectColors.danger;
  }

  Future<void> _showDatePicker(BuildContext context) async {
    final localizationController = Get.find<LocalizationController>();
    try {
      // Önce tarih seç
      final DateTime? selectedDate = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime.now(),
        lastDate: DateTime(2030),
        helpText: localizationController.translate('select_date'),
        cancelText: localizationController.translate('cancel'),
        confirmText: localizationController.translate('ok'),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.dark(
                primary: Colors.blue,
                onPrimary: Colors.white,
                surface: Colors.grey[900]!,
                onSurface: Colors.white,
              ),
            ),
            child: child!,
          );
        },
      );

      if (selectedDate != null) {
        // Sonra saat seç
        final TimeOfDay? selectedTime = await showTimePicker(
          context: context,
          initialTime: TimeOfDay(hour: 20, minute: 0),
          helpText: localizationController.translate('select_time'),
          cancelText: localizationController.translate('cancel'),
          confirmText: localizationController.translate('ok'),
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: ColorScheme.dark(
                  primary: Colors.blue,
                  onPrimary: Colors.white,
                  surface: Colors.grey[900]!,
                  onSurface: Colors.white,
                ),
              ),
              child: child!,
            );
          },
        );

        if (selectedTime != null) {
          // Tarih ve saati birleştir
          final DateTime fullDateTime = DateTime(
            selectedDate.year,
            selectedDate.month,
            selectedDate.day,
            selectedTime.hour,
            selectedTime.minute,
          );

          // Önce takvime kaydet
          await _saveMovieToCalendar(fullDateTime);
          _showSuccessMessage(context, fullDateTime);

          // Film ekleme sayacını artır
          _adController.incrementAddedMoviesCount();
        }
      }
    } catch (e) {
      final localizationController = Get.find<LocalizationController>();
      _showErrorMessage(context, localizationController.translate('date_error'));
    }
  }

  Future<void> _saveMovieToCalendar(DateTime selectedDate) async {
    final localizationController = Get.find<LocalizationController>();
    try {
      final prefs = await SharedPreferences.getInstance();

      String movieKey =
          movie.title?.hashCode.toString() ?? DateTime.now().millisecondsSinceEpoch.toString();

      await prefs.setString('movie_date_$movieKey', selectedDate.toIso8601String());
      await prefs.setString('movie_title_$movieKey', movie.title ?? '');

      // Film ID'sini kaydet (dil değiştiğinde güncelleme için)
      if (movie.id != null) {
        await prefs.setInt('movie_id_$movieKey', movie.id!);
      }

      if (movie.posterPath != null) {
        await prefs.setString('movie_poster_$movieKey', movie.posterPath!);
      }

      if (movie.overview != null) {
        await prefs.setString('movie_overview_$movieKey', movie.overview!);
      }

      if (movie.releaseDate != null) {
        await prefs.setString('movie_release_date_$movieKey', movie.releaseDate!);
      }

      if (movie.voteAverage != null) {
        await prefs.setDouble('movie_rating_$movieKey', movie.voteAverage!);
      }

      await prefs.setBool('movie_watched_$movieKey', false);

      // Bildirim zamanla - Seçilen tarih ve saatte hatırlatma gönder
      // Sadece gelecek tarihler için bildirim zamanla
      if (selectedDate.isAfter(DateTime.now())) {
        try {
          // Kullanıcının bildirim tercihini kontrol et
          final notificationsEnabled =
              await NotificationPreferenceService.areNotificationsEnabled();

          if (!notificationsEnabled) {
            // Bildirim kapalı ama film yine de takvime ekleniyor
            return;
          }

          // İzin kontrolü yap
          final hasPermission = await LocalNotificationService.checkAndRequestPermissions();

          if (!hasPermission) {
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content:
                      Text(localizationController.translate('notification_permission_required')),
                  backgroundColor: ProjectColors.danger,
                  duration: Duration(seconds: 3),
                ),
              );
            }
            return;
          }

          await LocalNotificationService.scheduleNotification(
            id: movie.id ?? movie.title.hashCode,
            title: localizationController.translate('movie_reminder_title'),
            body: localizationController
                .translate('movie_reminder_body')
                .replaceAll('{title}', movie.title ?? ''),
            scheduledDate: selectedDate,
            payload: movie.id?.toString(),
          );
        } catch (e) {
          // Bildirim zamanlanırken hata oluştu
        }
      }
    } catch (e) {
      // Film kaydedilirken hata oluştu
      rethrow;
    }
  }

  void _showSuccessMessage(BuildContext context, DateTime date) {
    final localizationController = Get.find<LocalizationController>();
    final formattedDate = "${date.day}/${date.month}/${date.year}";
    final formattedTime =
        "${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}";

    // Çeviriyi al ve placeholder'ları değiştir
    String message = localizationController.translate('movie_added');
    message = message.replaceAll('{title}', movie.title ?? '');
    message = message.replaceAll('{date}', formattedDate);
    message = message.replaceAll('{time}', formattedTime);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                message,
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
        backgroundColor: ProjectColors.success,
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _showErrorMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                message,
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
        backgroundColor: ProjectColors.danger,
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  Widget _buildTrailerButton(LocalizationController localizationController) {
    return Center(
      child: Obx(() {
        final themeController = Get.find<ThemeController>();
        final isDark = themeController.isDarkMode.value;
        return ElevatedButton(
          onPressed: () => _openTrailer(),
          style: ElevatedButton.styleFrom(
            backgroundColor: isDark ? ProjectColors.primary : ProjectColors.surfaceHigh,
            foregroundColor: isDark ? Colors.white : ProjectColors.textPrimary,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: BorderSide(color: ProjectColors.border, width: 1.5),
            ),
            elevation: 2,
            shadowColor: ProjectColors.textSecondary.withOpacity(0.2),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/youtube_logo.png',
                height: 20,
                width: 20,
              ),
              const SizedBox(width: 12),
              Text(
                localizationController.translate('watch_trailer'),
                style: GoogleFonts.roboto(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                  color: isDark ? Colors.white : ProjectColors.textPrimary,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Future<void> _openTrailer() async {
    if (_movie.trailerKey == null) return;

    final url = Uri.parse('https://www.youtube.com/watch?v=${_movie.trailerKey}');

    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Fragman açılamadı'),
              backgroundColor: ProjectColors.danger,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Hata: ${e.toString()}'),
            backgroundColor: ProjectColors.danger,
          ),
        );
      }
    }
  }

  Widget _buildCastSection(LocalizationController localizationController) {
    // Profil fotoğrafı olan oyuncuları filtrele
    final filteredCast = _movie.cast!.where((actor) => actor.profilePath != null).toList();

    // Eğer gösterilecek oyuncu yoksa bölümü gösterme
    if (filteredCast.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          localizationController.translate('cast'),
          style: GoogleFonts.plusJakartaSans(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: ProjectColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Divider(color: ProjectColors.border),
        const SizedBox(height: 16),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: filteredCast.length,
            itemBuilder: (context, index) {
              final actor = filteredCast[index];
              return _buildCastCard(actor);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCastCard(Cast actor) {
    return InkWell(
      onTap: () {
        showDialog(
          context: context,
          builder: (context) => ActorDetailsDialog(actor: actor),
        );
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 120,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          children: [
            Container(
              height: 120,
              width: 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ProjectColors.border, width: 1),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  "${Constant.imagePath}${actor.profilePath}",
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => _buildActorPlaceholder(),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              actor.name ?? '',
              style: GoogleFonts.roboto(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: ProjectColors.textPrimary,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              actor.character ?? '',
              style: GoogleFonts.roboto(
                fontSize: 11,
                fontWeight: FontWeight.w400,
                color: ProjectColors.textSecondary,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActorPlaceholder() {
    return Container(
      color: ProjectColors.surfaceHigh,
      child: Center(
        child: Icon(
          Icons.person,
          size: 48,
          color: Colors.white54,
        ),
      ),
    );
  }

  Widget _buildWatchProvidersSection(LocalizationController localizationController) {
    final providers = _movie.watchProviders?.getAllProviders() ?? [];

    // Eğer gösterilecek platform yoksa bölümü gösterme
    if (providers.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          localizationController.translate('watch_on'),
          style: GoogleFonts.plusJakartaSans(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: ProjectColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Divider(color: ProjectColors.border),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: providers.map((provider) => _buildProviderCard(provider)).toList(),
        ),
        const SizedBox(height: 12),
        // JustWatch attribution
        Row(
          children: [
            Icon(Icons.info_outline, size: 14, color: ProjectColors.textSecondary),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                localizationController.translate('justwatch_attribution'),
                style: GoogleFonts.roboto(
                  fontSize: 11,
                  fontStyle: FontStyle.italic,
                  color: ProjectColors.textSecondary,
                ),
                overflow: TextOverflow.visible,
                softWrap: true,
              ),
            ),
          ],
        ),
        // Eğer deep link varsa göster
        if (_movie.watchProviders?.link != null) ...[
          const SizedBox(height: 16),
          Center(
            child: Obx(() {
              final themeController = Get.find<ThemeController>();
              final isDark = themeController.isDarkMode.value;
              return ElevatedButton.icon(
                onPressed: () => _openWatchProviderLink(),
                icon: Icon(
                  Icons.open_in_new,
                  size: 18,
                  color: isDark ? Colors.white : ProjectColors.textPrimary,
                ),
                label: Text(
                  localizationController.translate('view_all_options'),
                  style: GoogleFonts.roboto(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : ProjectColors.textPrimary,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDark ? ProjectColors.primary : ProjectColors.surfaceHigh,
                  foregroundColor: isDark ? Colors.white : ProjectColors.textPrimary,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: ProjectColors.border, width: 1.5),
                  ),
                  elevation: 2,
                  shadowColor: ProjectColors.textSecondary.withOpacity(0.2),
                ),
              );
            }),
          ),
        ],
      ],
    );
  }

  Widget _buildProviderCard(provider) {
    return Obx(() {
      final themeController = Get.find<ThemeController>();
      final isDark = themeController.isDarkMode.value;
      return Container(
        width: 70,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ProjectColors.border, width: 1),
                color: isDark ? ProjectColors.surfaceHigh : Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: isDark ? Colors.black26 : Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: provider.logoPath != null
                    ? Image.network(
                        "${Constant.imagePath}${provider.logoPath}",
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => _buildProviderPlaceholder(),
                      )
                    : _buildProviderPlaceholder(),
              ),
            ),
            const SizedBox(height: 6),
            SizedBox(
              width: 70,
              child: Text(
                provider.providerName ?? '',
                style: GoogleFonts.roboto(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: ProjectColors.textPrimary,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildProviderPlaceholder() {
    return Container(
      color: ProjectColors.surfaceHigh,
      child: Center(
        child: Icon(
          Icons.play_circle_outline,
          size: 32,
          color: Colors.white54,
        ),
      ),
    );
  }

  Future<void> _openWatchProviderLink() async {
    if (_movie.watchProviders?.link == null) return;

    final url = Uri.parse(_movie.watchProviders!.link!);

    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Link açılamadı'),
              backgroundColor: ProjectColors.danger,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Hata: ${e.toString()}'),
            backgroundColor: ProjectColors.danger,
          ),
        );
      }
    }
  }
}
