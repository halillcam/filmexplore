import 'package:filmexplore/models/movie.dart';
import 'package:filmexplore/api/api.dart';
import 'package:filmexplore/views/calendar_view.dart';
import 'package:filmexplore/views/details_screen.dart';
import 'package:filmexplore/views/settings_screen.dart';
import 'package:filmexplore/widgets/movies_slider.dart';
import 'package:filmexplore/widgets/trending_Slider.dart';
import 'package:filmexplore/colors.dart';
import 'package:filmexplore/controllers/localization_controller.dart';
import 'package:filmexplore/controllers/theme_controller.dart';
import 'package:get/get.dart';
import '../controllers/personalized_movie_controller.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:async';

class MainpageView extends StatefulWidget {
  const MainpageView({super.key});

  @override
  State<MainpageView> createState() => _MainpageViewState();
}

class _MainpageViewState extends State<MainpageView> {
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();
  List<Movie>? _searchResults;
  bool _isSearchLoading = false;
  Timer? _debounceTimer;
  String _lastSearchQuery = '';

  late LocalizationController localizationController;

  late Future<List<Movie>?> trendingMovies;
  late Future<List<Movie>?> upComingMovies;

  // Kategori filmler
  late Map<int, Future<List<Movie>?>> genreMovies;

  // Kategori listesi (ID, key)
  final List<Map<String, dynamic>> genres = [
    {'id': 28, 'key': 'action'},
    {'id': 35, 'key': 'comedy'},
    {'id': 80, 'key': 'crime'},
    {'id': 99, 'key': 'documentary'},
    {'id': 18, 'key': 'drama'},
    {'id': 10751, 'key': 'family'},
    {'id': 14, 'key': 'fantasy'},
    {'id': 36, 'key': 'history'},
    {'id': 27, 'key': 'horror'},
    {'id': 10402, 'key': 'music'},
    {'id': 9648, 'key': 'mystery'},
    {'id': 10749, 'key': 'romance'},
    {'id': 878, 'key': 'science_fiction'},
    {'id': 53, 'key': 'thriller'},
    {'id': 10752, 'key': 'war'},
    {'id': 37, 'key': 'western'},
  ];

  final PersonalizedMovieController personalizedController = Get.put(PersonalizedMovieController());

  @override
  void initState() {
    super.initState();

    // Localization controller'ı initialize et
    try {
      localizationController = Get.find<LocalizationController>();
    } catch (e) {
      localizationController = Get.put(LocalizationController());
    }

    _initializeMovieData();

    // Personalized movies'ı yükle
    personalizedController.loadPersonalizedMovies();

    // Dil değiştiğinde verileri yeniden yükle
    ever(localizationController.currentLanguageCode, (_) {
      setState(() {
        _initializeMovieData();
        if (_isSearching && _lastSearchQuery.isNotEmpty) {
          _performSearch(_lastSearchQuery);
        }
      });
      personalizedController.loadPersonalizedMovies();
    });
  }

  void _initializeMovieData() {
    trendingMovies = Api().getTrendingMovies();
    upComingMovies = Api().getUpcomingMovies();

    // Her kategori için filmler çek
    genreMovies = {};
    for (var genre in genres) {
      genreMovies[genre['id']] = Api().getMoviesByGenre(genre['id']);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debounceTimer?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    _debounceTimer?.cancel();

    if (query.trim().isEmpty) {
      if (_searchResults != null || _isSearchLoading) {
        setState(() {
          _searchResults = null;
          _isSearchLoading = false;
          _lastSearchQuery = '';
        });
      }
      return;
    }

    // Çok kısa sorguları görmezden gel
    if (query.trim().length < 2) {
      return;
    }

    _debounceTimer = Timer(const Duration(milliseconds: 600), () {
      if (query.trim() != _lastSearchQuery && mounted) {
        _performSearch(query.trim());
      }
    });
  }

  Future<void> _performSearch(String query) async {
    if (query.isEmpty || query.length < 2 || !mounted) return;

    setState(() {
      _isSearchLoading = true;
      _lastSearchQuery = query;
    });

    try {
      final results = await Api().searchMovies(query);
      if (mounted && _lastSearchQuery == query) {
        setState(() {
          // Sonuçları filtrele - posterPath olmayan filmleri de kaldır
          _searchResults =
              (results).where((movie) => movie.title != null && movie.posterPath != null).toList();
          _isSearchLoading = false;
        });
      }
    } catch (e) {
      if (mounted && _lastSearchQuery == query) {
        setState(() {
          _searchResults = [];
          _isSearchLoading = false;
        });
        _showErrorMessage(localizationController.translate('search_error'));
      }
    }
  }

  void _showErrorMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: ProjectColors.danger,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      if (!_isSearching) {
        _clearSearch();
      }
    });
  }

  void _clearSearch() {
    _searchController.clear();
    _searchResults = null;
    _isSearchLoading = false;
    _lastSearchQuery = '';
    _debounceTimer?.cancel();
  }

  void _navigateToDetails(Movie movie) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailsScreen(movie: movie),
      ),
    );
  }

  @override
  @override
  Widget build(BuildContext context) {
    // Her build'de controller'ı güncelle
    try {
      localizationController = Get.find<LocalizationController>();
    } catch (_) {}
    return Scaffold(
      appBar: _buildAppBar(),
      drawer: _buildDrawer(context),
      body: Obx(() {
        // Dil değiştiğinde TÜM body rebuild olur
        final _ = localizationController.currentLanguageCode.value;
        return _isSearching ? _buildSearchBody() : _buildMainBody();
      }),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return PreferredSize(
      preferredSize: const Size.fromHeight(kToolbarHeight),
      child: Obx(() => AppBar(
            leading: Builder(
              builder: (context) => IconButton(
                onPressed: () => Scaffold.of(context).openDrawer(),
                icon: Icon(Icons.menu_rounded, color: ProjectColors.textPrimary),
              ),
            ),
            actions: [
              IconButton(
                onPressed: _toggleSearch,
                icon: Icon(_isSearching ? Icons.close : Icons.search_rounded,
                    color: ProjectColors.textPrimary),
              ),
              IconButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CalendarView()),
                ),
                icon: Icon(Icons.calendar_month_rounded, color: ProjectColors.textPrimary),
              ),
            ],
            title: _isSearching
                ? _buildSearchField()
                : Image.asset(
                    'assets/filmexplore_logo.png',
                    height: 50,
                    fit: BoxFit.contain,
                  ),
            elevation: 0,
            backgroundColor: ProjectColors.surface,
          )),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: ProjectColors.surface,
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [ProjectColors.primary, ProjectColors.secondary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.movie_filter_rounded, color: Colors.white, size: 48),
                const SizedBox(height: 12),
                Obx(() => Text(
                      localizationController.translate('filmexplore'),
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: 0.3,
                      ),
                    )),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                ListTile(
                  leading: Icon(Icons.settings_rounded, color: ProjectColors.textPrimary),
                  title: Obx(() => Text(
                        localizationController.translate('settings'),
                        style: TextStyle(color: ProjectColors.textPrimary, fontSize: 16),
                      )),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SettingsScreen()),
                    );
                  },
                ),
                Divider(color: ProjectColors.border, thickness: 1),
              ],
            ),
          ),
          // Uygulama Hakkında Card
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(() => Text(
                      localizationController.translate('about'),
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: ProjectColors.textPrimary,
                      ),
                    )),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [ProjectColors.surface, ProjectColors.surfaceHigh],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: ProjectColors.border, width: 1),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.movie_filter_rounded, color: ProjectColors.primary, size: 32),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Filmexplore',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: ProjectColors.textPrimary,
                                ),
                              ),
                              Text(
                                'v1.0.0',
                                style: GoogleFonts.roboto(
                                  fontSize: 12,
                                  color: ProjectColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Divider(color: ProjectColors.border),
                      const SizedBox(height: 8),
                      Obx(() => Text(
                            localizationController.translate('about_description'),
                            style: GoogleFonts.roboto(
                              fontSize: 12,
                              color: ProjectColors.textSecondary,
                              height: 1.5,
                            ),
                          )),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () => _launchURL(),
                          icon: Icon(Icons.open_in_new, size: 16, color: Colors.white),
                          label: Obx(() => Text(
                                localizationController.translate('privacy_policy'),
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              )),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ProjectColors.primary,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _launchURL() async {
    final Uri url = Uri.parse('https://halillcam.github.io/Filmexplore_Privacy_Policy/');
    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        _showErrorMessage(localizationController.translate('url_error'));
      }
    } catch (e) {
      _showErrorMessage('${localizationController.translate('error')}$e');
    }
  }

  Widget _buildSearchField() {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: ProjectColors.surfaceHigh,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ProjectColors.border, width: 1),
      ),
      child: Obx(() => TextField(
            controller: _searchController,
            autofocus: true,
            style: GoogleFonts.roboto(color: ProjectColors.textPrimary, fontSize: 14),
            decoration: InputDecoration(
              hintText: localizationController.translate('search_hint'),
              hintStyle: GoogleFonts.roboto(color: ProjectColors.textSecondary, fontSize: 14),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              prefixIcon: Icon(Icons.search_rounded, color: ProjectColors.textSecondary, size: 20),
            ),
            onChanged: _onSearchChanged,
          )),
    );
  }

  Widget _buildSearchBody() {
    if (_isSearchLoading) {
      return _buildLoadingState();
    }

    if (_searchResults == null) {
      return _buildEmptySearchState();
    }

    if (_searchResults!.isEmpty) {
      return _buildNoResultsState();
    }

    return _buildSearchResults();
  }

  Widget _buildLoadingState() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            ProjectColors.scaffoldBgColor,
            ProjectColors.surface,
          ],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(ProjectColors.primary),
            ),
            const SizedBox(height: 16),
            Obx(() => Text(
                  localizationController.translate('searching'),
                  style: GoogleFonts.roboto(
                    color: ProjectColors.textSecondary,
                    fontSize: 16,
                  ),
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptySearchState() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            ProjectColors.scaffoldBgColor,
            ProjectColors.surface,
          ],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_rounded, size: 64, color: ProjectColors.textSecondary),
            const SizedBox(height: 16),
            Obx(() => Text(
                  localizationController.translate('search_empty_title'),
                  style: GoogleFonts.roboto(
                    color: ProjectColors.textSecondary,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildNoResultsState() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            ProjectColors.scaffoldBgColor,
            ProjectColors.surface,
          ],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.movie_outlined, size: 64, color: ProjectColors.textSecondary),
            const SizedBox(height: 16),
            Obx(() => Text(
                  localizationController.translate('no_results'),
                  style: GoogleFonts.roboto(
                    color: ProjectColors.textSecondary,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                )),
            const SizedBox(height: 8),
            Obx(() => Text(
                  localizationController.translate('try_different'),
                  style: GoogleFonts.roboto(
                    color: ProjectColors.textSecondary,
                    fontSize: 14,
                  ),
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchResults() {
    return Container(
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
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _searchResults!.length,
        itemBuilder: (context, index) {
          final movie = _searchResults![index];
          return _buildMovieCard(movie);
        },
      ),
    );
  }

  Widget _buildMovieCard(Movie movie) {
    return Card(
      color: ProjectColors.surface,
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      shadowColor: ProjectColors.textPrimary.withOpacity(0.2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: ProjectColors.border, width: 1),
      ),
      child: InkWell(
        onTap: () => _navigateToDetails(movie),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildMoviePoster(movie),
              const SizedBox(width: 12),
              Expanded(child: _buildMovieInfo(movie)),
              _buildRatingBadge(movie),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMoviePoster(Movie movie) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        'https://image.tmdb.org/secure/t/p/w200${movie.posterPath}',
        width: 60,
        height: 90,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _buildMovieInfo(Movie movie) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          movie.title ?? 'Bilinmeyen Film',
          style: GoogleFonts.plusJakartaSans(
            color: ProjectColors.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        if (movie.releaseDate != null) ...[
          const SizedBox(height: 4),
          Text(
            _formatDate(movie.releaseDate!),
            style: GoogleFonts.roboto(
              color: ProjectColors.textSecondary,
              fontSize: 12,
            ),
          ),
        ],
        if (movie.overview != null) ...[
          const SizedBox(height: 8),
          Text(
            movie.overview!,
            style: GoogleFonts.roboto(
              color: ProjectColors.textSecondary,
              fontSize: 13,
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ],
    );
  }

  Widget _buildRatingBadge(Movie movie) {
    if (movie.voteAverage == null) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            _getRatingColor(movie.voteAverage!),
            _getRatingColor(movie.voteAverage!).withOpacity(0.7),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: _getRatingColor(movie.voteAverage!).withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star_rounded, color: Colors.white, size: 14),
          const SizedBox(height: 2),
          Text(
            movie.voteAverage!.toStringAsFixed(1),
            style: GoogleFonts.roboto(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Color _getRatingColor(double rating) {
    if (rating >= 7.5) return ProjectColors.success;
    if (rating >= 6.0) return ProjectColors.warning;
    return ProjectColors.danger;
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return "${date.day}/${date.month}/${date.year}";
    } catch (e) {
      return dateString;
    }
  }

  Widget _buildMainBody() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          // Dil değiştiğinde Column'ı yeniden oluştur
          key: ValueKey('main_body_${localizationController.currentLanguageCode.value}'),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Size Özel bölümü - EN ÜST
            Obx(() {
              if (personalizedController.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }
              if (personalizedController.personalizedMovies.isNotEmpty) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle('personalized'),
                    const SizedBox(height: 20),
                    TrendingSlider(
                        snapshot: AsyncSnapshot.withData(
                            ConnectionState.done, personalizedController.personalizedMovies)),
                  ],
                );
              }
              return const SizedBox.shrink();
            }),
            const SizedBox(height: 32),
            // Trend Filmler
            _buildSection('trending', trendingMovies, MoviesSlider.new),
            const SizedBox(height: 32),
            // Yakında Çıkacak Filmler
            _buildSection('upcoming', upComingMovies, MoviesSlider.new),
            const SizedBox(height: 32),
            // Tüm kategoriler
            ...genres.map((genre) {
              return Column(
                children: [
                  _buildSection(
                    genre['key'],
                    genreMovies[genre['id']]!,
                    MoviesSlider.new,
                  ),
                  const SizedBox(height: 32),
                ],
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String titleKey) {
    return Obx(
      () {
        // Controller'ı her seferinde taze al
        final controller = Get.find<LocalizationController>();
        final languageCode = controller.currentLanguageCode.value;
        final themeController = Get.find<ThemeController>();

        return Text(
          controller.translate(titleKey),
          // Key ekleyerek widget'ın yeniden oluşturulmasını zorla
          key: ValueKey('$titleKey-$languageCode'),
          style: GoogleFonts.poppins(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: themeController.isDarkMode.value
                ? ProjectColors.primary
                : ProjectColors.textPrimary,
            letterSpacing: 0.3,
          ),
        );
      },
    );
  }

  Widget _buildSection(String titleKey, Future<List<Movie>?> future,
      Widget Function({required AsyncSnapshot snapshot}) sliderBuilder) {
    return Obx(() {
      final languageCode = localizationController.currentLanguageCode.value;
      return Column(
        key: ValueKey('section_${titleKey}_$languageCode'),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle(titleKey),
          const SizedBox(height: 20),
          FutureBuilder(
            future: future,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Center(
                  child: Column(
                    children: [
                      const Icon(Icons.error_outline, color: Colors.redAccent, size: 48),
                      const SizedBox(height: 8),
                      const Text(
                        'Bir hata oluştu',
                        style: TextStyle(color: Colors.redAccent),
                      ),
                    ],
                  ),
                );
              } else if (snapshot.hasData) {
                return sliderBuilder(snapshot: snapshot);
              } else {
                return const Center(child: CircularProgressIndicator());
              }
            },
          ),
        ],
      );
    });
  }
}
