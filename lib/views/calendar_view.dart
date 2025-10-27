import 'package:filmexplore/models/schedule_model.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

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

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );
    _loadScheduledMovies();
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
            String? movieTitle = prefs.getString('movie_title_$movieKey');
            String? moviePoster = prefs.getString('movie_poster_$movieKey');
            String? movieOverview = prefs.getString('movie_overview_$movieKey');
            String? movieReleaseDate = prefs.getString('movie_release_date_$movieKey');
            double? movieRating = prefs.getDouble('movie_rating_$movieKey');
            bool isWatched = prefs.getBool('movie_watched_$movieKey') ?? false;

            if (movieTitle != null) {
              movies.add(ScheduleModel(
                movieKey: movieKey,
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
      print('Filmler yüklenirken hata: $e');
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
      print('İzlenme durumu güncellenirken hata: $e');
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
              Icon(Icons.delete_sweep, color: Colors.white),
              SizedBox(width: 8),
              Text(
                'Tüm filmler takvimden temizlendi!',
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
          backgroundColor: Colors.red[600],
          duration: Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      );
    } catch (e) {
      print('Filmler temizlenirken hata: $e');
      // Hata mesajı göster
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Filmler temizlenirken bir hata oluştu!'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _showClearAllDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: Row(
            children: [
              Icon(Icons.warning, color: Colors.orange, size: 28),
              SizedBox(width: 8),
              Text(
                'Tümünü Temizle',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          content: Text(
            'Takvimdeki tüm filmleri silmek istediğinizden emin misiniz? Bu işlem geri alınamaz.',
            style: TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                'Hayır',
                style: TextStyle(
                  color: Colors.grey[600],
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
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'Evet, Temizle',
                style: TextStyle(fontWeight: FontWeight.bold),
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
              color: Colors.white,
            ),
            SizedBox(width: 8),
            Text(
              isWatched ? 'Film izlendi olarak işaretlendi!' : 'Film izlenmedi olarak işaretlendi!',
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
        backgroundColor: isWatched ? Colors.green : Colors.orange,
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  String _formatDate(DateTime date) {
    List<String> months = [
      'Ocak',
      'Şubat',
      'Mart',
      'Nisan',
      'Mayıs',
      'Haziran',
      'Temmuz',
      'Ağustos',
      'Eylül',
      'Ekim',
      'Kasım',
      'Aralık'
    ];

    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  Color _getDateColor(DateTime scheduledDate, bool isWatched) {
    if (isWatched) return Colors.green;

    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);
    DateTime scheduleDay = DateTime(scheduledDate.year, scheduledDate.month, scheduledDate.day);

    if (scheduleDay.isBefore(today)) {
      return Colors.red; // Geçmiş tarih
    } else if (scheduleDay.isAtSameMomentAs(today)) {
      return Colors.orange; // Bugün
    } else {
      return Colors.blue; // Gelecek tarih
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
          "Film Takvimi",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: () {
              setState(() {
                isLoading = true;
              });
              _loadScheduledMovies();
            },
          ),
          if (scheduledMovies.isNotEmpty)
            IconButton(
              icon: Icon(Icons.delete_sweep),
              onPressed: _showClearAllDialog,
              tooltip: 'Tümünü Temizle',
            ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue[700]!, Colors.blue[50]!],
          ),
        ),
        child: isLoading
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: Colors.white),
                    SizedBox(height: 16),
                    Text(
                      'Filmler yükleniyor...',
                      style: TextStyle(color: Colors.white, fontSize: 16),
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
                          color: Colors.white70,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Henüz takvime film eklemediniz',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Film detay sayfasından "Takvime Ekle" butonunu kullanarak filmlerinizi planlayın',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.all(16),
                    itemCount: scheduledMovies.length,
                    itemBuilder: (context, index) {
                      final movie = scheduledMovies[index];
                      return Card(
                        margin: EdgeInsets.only(bottom: 12),
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: AnimatedBuilder(
                          animation: _scaleAnimation,
                          builder: (context, child) {
                            return Transform.scale(
                              scale: movie.isWatched ? _scaleAnimation.value : 1.0,
                              child: ListTile(
                                contentPadding: EdgeInsets.all(12),
                                leading: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Container(
                                    width: 50,
                                    height: 75,
                                    child: movie.posterPath != null && movie.posterPath!.isNotEmpty
                                        ? Image.network(
                                            _getFullPosterUrl(movie.posterPath),
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) {
                                              return Container(
                                                color: Colors.transparent,
                                                child: Icon(
                                                  Icons.movie,
                                                  color: Colors.transparent,
                                                  size: 30,
                                                ),
                                              );
                                            },
                                          )
                                        : Container(
                                            color: Colors.grey[300],
                                            child: Icon(
                                              Icons.movie,
                                              color: Colors.grey[600],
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
                                    color: movie.isWatched ? Colors.grey[600] : Colors.blue,
                                    decoration: movie.isWatched ? TextDecoration.lineThrough : null,
                                  ),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 4),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.calendar_today,
                                          size: 16,
                                          color:
                                              _getDateColor(movie.scheduledDate, movie.isWatched),
                                        ),
                                        SizedBox(width: 4),
                                        Text(
                                          _formatDate(movie.scheduledDate),
                                          style: TextStyle(
                                            color:
                                                _getDateColor(movie.scheduledDate, movie.isWatched),
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                    if (movie.releaseDate != null) ...[
                                      SizedBox(height: 2),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.date_range,
                                            size: 14,
                                            color: Colors.grey[600],
                                          ),
                                          SizedBox(width: 4),
                                          Text(
                                            'Yapım: ${movie.releaseDate}',
                                            style: TextStyle(
                                              color: Colors.grey[600],
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                    if (movie.voteAverage != null) ...[
                                      SizedBox(height: 2),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.star,
                                            size: 14,
                                            color: Colors.amber,
                                          ),
                                          SizedBox(width: 4),
                                          Text(
                                            '${movie.voteAverage!.toStringAsFixed(1)}/10',
                                            style: TextStyle(
                                              color: Colors.grey[600],
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                    if (movie.isWatched) ...[
                                      SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.check_circle,
                                            size: 16,
                                            color: Colors.green,
                                          ),
                                          SizedBox(width: 4),
                                          Text(
                                            'İzlendi',
                                            style: TextStyle(
                                              color: Colors.green,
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
                                    duration: Duration(milliseconds: 200),
                                    padding: EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: movie.isWatched ? Colors.green : Colors.black,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Icon(
                                      movie.isWatched ? Icons.check : Icons.check_box_outline_blank,
                                      color: movie.isWatched ? Colors.white : Colors.grey[600],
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
    );
  }
}

// Film takvim modeli - Movie sınıfına uygun
/*class MovieSchedule {
  final String movieKey; // Unique key olarak title'ın hash'i kullanılacak
  final String title;
  final String? posterPath;
  final String? overview;
  final String? releaseDate;
  final double? voteAverage;
  final DateTime scheduledDate;
  bool isWatched;

  MovieSchedule({
    required this.movieKey,
    required this.title,
    this.posterPath,
    this.overview,
    this.releaseDate,
    this.voteAverage,
    required this.scheduledDate,
    this.isWatched = false,
  });
}*/
