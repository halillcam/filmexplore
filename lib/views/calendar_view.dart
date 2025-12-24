import 'package:filmexplore/models/schedule_model.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';
import 'package:filmexplore/controllers/localization_controller.dart';
import 'package:filmexplore/controllers/ad_controller.dart';
import 'package:filmexplore/colors.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:filmexplore/api/api.dart';

class CalendarView extends StatefulWidget {
  const CalendarView({super.key});

  @override
  State<CalendarView> createState() => _CalendarViewState();
}

class _CalendarViewState extends State<CalendarView> with TickerProviderStateMixin {
  List<ScheduleModel> scheduledMovies = [];
  bool isLoading = true;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late LocalizationController localizationController;
  late AdController _adController;

  @override
  void initState() {
    super.initState();
    localizationController = Get.find<LocalizationController>();

    // AdController'ı initialize et
    try {
      _adController = Get.find<AdController>();
    } catch (e) {
      _adController = Get.put(AdController());
    }

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );
    _loadScheduledMovies();

    // Dil değiştiğinde sayfayı yenile
    ever(localizationController.currentLanguageCode, (_) {
      setState(() {});
      _updateMoviesWithCurrentLanguage();
    });
  }

  /// Dil değiştiğinde mevcut filmlerin bilgilerini API'den güncelle
  Future<void> _updateMoviesWithCurrentLanguage() async {
    try {
      setState(() {
        isLoading = true;
      });

      final prefs = await SharedPreferences.getInstance();
      int updatedCount = 0;

      for (var movie in scheduledMovies) {
        int? movieId = movie.movieId;

        // Eğer movie ID yoksa, film adından aramaya çalış
        if (movieId == null && movie.title.isNotEmpty) {
          try {
            final searchResults = await Api().searchMovies(movie.title);
            if (searchResults.isNotEmpty) {
              // İlk sonucu kullan ve ID'yi kaydet
              movieId = searchResults.first.id;
              if (movieId != null) {
                await prefs.setInt('movie_id_${movie.movieKey}', movieId);
                print('🔍 Film ID bulundu ve kaydedildi: ${movie.title} -> $movieId');
              }
            }
          } catch (e) {
            print('⚠️ Film ID bulunamadı: ${movie.title}');
          }
        }

        if (movieId != null) {
          // API'den güncel film bilgilerini al
          final updatedMovie = await Api().getMovieDetails(movieId);

          if (updatedMovie != null) {
            // Güncel bilgileri SharedPreferences'a kaydet
            await prefs.setString(
                'movie_title_${movie.movieKey}', updatedMovie.title ?? movie.title);

            if (updatedMovie.posterPath != null) {
              await prefs.setString('movie_poster_${movie.movieKey}', updatedMovie.posterPath!);
            }

            if (updatedMovie.overview != null) {
              await prefs.setString('movie_overview_${movie.movieKey}', updatedMovie.overview!);
            }

            updatedCount++;
          }
        }
      }

      print('✅ $updatedCount film güncellendi');

      // Filmleri yeniden yükle
      await _loadScheduledMovies();
    } catch (e) {
      print('❌ Error updating movies: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _loadScheduledMovies() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<ScheduleModel> movies = [];

      // SharedPreferences'tan tüm key'leri al
      Set<String> keys = prefs.getKeys();

      for (String key in keys) {
        if (key.startsWith('movie_date_')) {
          String movieKey = key.replaceFirst('movie_date_', '');
          String? dateString = prefs.getString(key);

          if (dateString != null) {
            DateTime scheduledDate = DateTime.parse(dateString);

            // Film bilgilerini al
            int? movieId = prefs.getInt('movie_id_$movieKey');
            String? movieTitle = prefs.getString('movie_title_$movieKey');
            String? moviePoster = prefs.getString('movie_poster_$movieKey');
            String? movieOverview = prefs.getString('movie_overview_$movieKey');
            String? movieReleaseDate = prefs.getString('movie_release_date_$movieKey');
            double? movieRating = prefs.getDouble('movie_rating_$movieKey');
            bool isWatched = prefs.getBool('movie_watched_$movieKey') ?? false;

            if (movieTitle != null) {
              movies.add(ScheduleModel(
                movieKey: movieKey,
                movieId: movieId,
                title: movieTitle,
                posterPath: moviePoster,
                overview: movieOverview,
                releaseDate: movieReleaseDate,
                voteAverage: movieRating,
                scheduledDate: scheduledDate,
                isWatched: isWatched,
              ));
            }
          }
        }
      }

      // Tarihe göre sırala (yakın tarihler önce)
      movies.sort((a, b) => a.scheduledDate.compareTo(b.scheduledDate));

      setState(() {
        scheduledMovies = movies;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _toggleWatchedStatus(String movieKey, bool newStatus) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('movie_watched_$movieKey', newStatus);

      setState(() {
        int index = scheduledMovies.indexWhere((movie) => movie.movieKey == movieKey);
        if (index != -1) {
          scheduledMovies[index].isWatched = newStatus;
        }
      });

      // Animasyon çal
      _animationController.forward().then((_) {
        _animationController.reverse();
      });

      // Toast mesajı göster
      _showStatusMessage(newStatus);
    } catch (e) {
      // İzlenme durumu güncellenirken hata
    }
  }

  Future<void> _clearAllMovies() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Tüm film ile ilgili key'leri bul ve sil
      Set<String> keys = prefs.getKeys();
      List<String> movieKeys = keys
          .where((key) =>
              key.startsWith('movie_date_') ||
              key.startsWith('movie_title_') ||
              key.startsWith('movie_poster_') ||
              key.startsWith('movie_overview_') ||
              key.startsWith('movie_release_date_') ||
              key.startsWith('movie_rating_') ||
              key.startsWith('movie_watched_'))
          .toList();

      for (String key in movieKeys) {
        await prefs.remove(key);
      }

      setState(() {
        scheduledMovies.clear();
      });

      // Başarı mesajı göster
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.delete_sweep, color: ProjectColors.textPrimary),
              const SizedBox(width: 8),
              Text(
                localizationController.translate('all_movies_cleared'),
                style: TextStyle(color: ProjectColors.textPrimary),
              ),
            ],
          ),
          backgroundColor: ProjectColors.danger,
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      );
    } catch (e) {
      // Filmler temizlenirken hata
      // Hata mesajı göster
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(localizationController.translate('clear_error')),
          backgroundColor: ProjectColors.danger,
        ),
      );
    }
  }

  void _showClearAllDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: ProjectColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: Row(
            children: [
              Icon(Icons.warning, color: ProjectColors.warning, size: 28),
              const SizedBox(width: 8),
              Text(
                localizationController.translate('confirm_clear_all'),
                style: TextStyle(fontWeight: FontWeight.bold, color: ProjectColors.textPrimary),
              ),
            ],
          ),
          content: Text(
            localizationController.translate('confirm_clear_message'),
            style: TextStyle(fontSize: 16, color: ProjectColors.textSecondary),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                localizationController.translate('confirm_no'),
                style: TextStyle(
                  color: ProjectColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _clearAllMovies();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: ProjectColors.danger,
                foregroundColor: ProjectColors.textPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                localizationController.translate('confirm_yes'),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showStatusMessage(bool isWatched) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isWatched ? Icons.check_circle : Icons.cancel,
              color: ProjectColors.textPrimary,
            ),
            const SizedBox(width: 8),
            Text(
              isWatched
                  ? localizationController.translate('watched')
                  : localizationController.translate('not_watched'),
              style: TextStyle(color: ProjectColors.textPrimary),
            ),
          ],
        ),
        backgroundColor: isWatched ? ProjectColors.success : ProjectColors.warning,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  String _formatDate(DateTime date) {
    const List<String> monthKeys = [
      'january',
      'february',
      'march',
      'april',
      'may',
      'june',
      'july',
      'august',
      'september',
      'october',
      'november',
      'december'
    ];

    // Tarih ve saati göster
    final timeStr =
        '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    return '${date.day} ${localizationController.translate(monthKeys[date.month - 1])} ${date.year} - $timeStr';
  }

  Color _getDateColor(DateTime scheduledDate, bool isWatched) {
    if (isWatched) return ProjectColors.success;

    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);
    DateTime scheduleDay = DateTime(scheduledDate.year, scheduledDate.month, scheduledDate.day);

    if (scheduleDay.isBefore(today)) {
      return ProjectColors.danger; // Geçmiş tarih
    } else if (scheduleDay.isAtSameMomentAs(today)) {
      return ProjectColors.warning; // Bugün
    } else {
      return ProjectColors.primary; // Gelecek tarih
    }
  }

  String _getFullPosterUrl(String? posterPath) {
    if (posterPath == null || posterPath.isEmpty) return '';
    return 'https://image.tmdb.org/t/p/w500$posterPath';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          localizationController.translate('calendar_title'),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: ProjectColors.primary,
        foregroundColor: ProjectColors.textPrimary,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () async {
              setState(() {
                isLoading = true;
              });
              await _updateMoviesWithCurrentLanguage();
            },
            tooltip: 'Refresh & Update',
          ),
          if (scheduledMovies.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep),
              onPressed: _showClearAllDialog,
              tooltip: localizationController.translate('clear_all'),
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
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
              child: isLoading
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(color: ProjectColors.primary),
                          const SizedBox(height: 16),
                          Text(
                            localizationController.translate('movies_loading'),
                            style: TextStyle(color: ProjectColors.textPrimary, fontSize: 16),
                          ),
                        ],
                      ),
                    )
                  : scheduledMovies.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.movie_outlined,
                                size: 80,
                                color: ProjectColors.textSecondary,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                localizationController.translate('no_movies'),
                                style: TextStyle(
                                  color: ProjectColors.textPrimary,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                localizationController.translate('add_to_calendar'),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: ProjectColors.textSecondary,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: scheduledMovies.length,
                          itemBuilder: (context, index) {
                            final movie = scheduledMovies[index];
                            return Card(
                              color: ProjectColors.surface,
                              margin: const EdgeInsets.only(bottom: 12),
                              elevation: 4,
                              shadowColor: ProjectColors.textPrimary.withOpacity(0.2),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                                side: BorderSide(color: ProjectColors.border, width: 1),
                              ),
                              child: AnimatedBuilder(
                                animation: _scaleAnimation,
                                builder: (context, child) {
                                  return Transform.scale(
                                    scale: movie.isWatched ? _scaleAnimation.value : 1.0,
                                    child: ListTile(
                                      contentPadding: const EdgeInsets.all(12),
                                      leading: ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Container(
                                          width: 50,
                                          height: 75,
                                          child: movie.posterPath != null &&
                                                  movie.posterPath!.isNotEmpty
                                              ? Image.network(
                                                  _getFullPosterUrl(movie.posterPath),
                                                  fit: BoxFit.cover,
                                                  errorBuilder: (context, error, stackTrace) {
                                                    return Container(
                                                      color: ProjectColors.surfaceHigh,
                                                      child: Icon(
                                                        Icons.movie,
                                                        color: ProjectColors.textSecondary,
                                                        size: 30,
                                                      ),
                                                    );
                                                  },
                                                )
                                              : Container(
                                                  color: ProjectColors.surfaceHigh,
                                                  child: Icon(
                                                    Icons.movie,
                                                    color: ProjectColors.textSecondary,
                                                    size: 30,
                                                  ),
                                                ),
                                        ),
                                      ),
                                      title: Text(
                                        movie.title,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                          color: movie.isWatched
                                              ? ProjectColors.textSecondary
                                              : ProjectColors.primary,
                                          decoration:
                                              movie.isWatched ? TextDecoration.lineThrough : null,
                                        ),
                                      ),
                                      subtitle: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(height: 4),
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.calendar_today,
                                                size: 16,
                                                color: _getDateColor(
                                                    movie.scheduledDate, movie.isWatched),
                                              ),
                                              const SizedBox(width: 4),
                                              Text(
                                                _formatDate(movie.scheduledDate),
                                                style: TextStyle(
                                                  color: _getDateColor(
                                                      movie.scheduledDate, movie.isWatched),
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ],
                                          ),
                                          if (movie.releaseDate != null) ...[
                                            const SizedBox(height: 2),
                                            Row(
                                              children: [
                                                Icon(
                                                  Icons.date_range,
                                                  size: 14,
                                                  color: ProjectColors.textSecondary,
                                                ),
                                                const SizedBox(width: 4),
                                                Text(
                                                  '${localizationController.translate('production_date')}: ${movie.releaseDate}',
                                                  style: TextStyle(
                                                    color: ProjectColors.textSecondary,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                          if (movie.voteAverage != null) ...[
                                            const SizedBox(height: 2),
                                            Row(
                                              children: [
                                                Icon(
                                                  Icons.star,
                                                  size: 14,
                                                  color: ProjectColors.ratingColor,
                                                ),
                                                const SizedBox(width: 4),
                                                Text(
                                                  '${movie.voteAverage!.toStringAsFixed(1)}/10',
                                                  style: TextStyle(
                                                    color: ProjectColors.textSecondary,
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                          if (movie.isWatched) ...[
                                            const SizedBox(height: 4),
                                            Row(
                                              children: [
                                                Icon(
                                                  Icons.check_circle,
                                                  size: 16,
                                                  color: ProjectColors.success,
                                                ),
                                                const SizedBox(width: 4),
                                                Text(
                                                  localizationController.translate('watched_label'),
                                                  style: TextStyle(
                                                    color: ProjectColors.success,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ],
                                      ),
                                      trailing: GestureDetector(
                                        onTap: () =>
                                            _toggleWatchedStatus(movie.movieKey, !movie.isWatched),
                                        child: AnimatedContainer(
                                          duration: const Duration(milliseconds: 200),
                                          padding: const EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            color: movie.isWatched
                                                ? ProjectColors.success
                                                : ProjectColors.surfaceHigh,
                                            borderRadius: BorderRadius.circular(20),
                                            border:
                                                Border.all(color: ProjectColors.border, width: 1),
                                          ),
                                          child: Icon(
                                            movie.isWatched
                                                ? Icons.check
                                                : Icons.check_box_outline_blank,
                                            color: movie.isWatched
                                                ? ProjectColors.textPrimary
                                                : ProjectColors.textSecondary,
                                            size: 24,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),
            ),
          ),
          // Banner Reklam
          Obx(() => _adController.isBannerLoaded.value && _adController.bannerAd != null
              ? Container(
                  width: _adController.bannerAd!.size.width.toDouble(),
                  height: _adController.bannerAd!.size.height.toDouble(),
                  color: ProjectColors.surface,
                  child: AdWidget(ad: _adController.bannerAd!),
                )
              : const SizedBox.shrink()),
        ],
      ),
    );
  }
}
