import 'package:filmexplore/models/movie.dart';
import 'package:filmexplore/api/api.dart';
import 'package:filmexplore/views/calendar_view.dart';
import 'package:filmexplore/views/details_screen.dart';
import 'package:filmexplore/widgets/movies_slider.dart';
import 'package:filmexplore/widgets/trending_Slider.dart';
import 'package:filmexplore/colors.dart';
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

  late Future<List<Movie>?> trendingMovies;
  late Future<List<Movie>?> upComingMovies;

  final PersonalizedMovieController personalizedController = Get.put(PersonalizedMovieController());

  @override
  void initState() {
    super.initState();
    _initializeMovieData();
    // Personalized movies'ı sadece kategoriler seçildiyse yükle
    Future.delayed(const Duration(milliseconds: 500), () {
      personalizedController.loadPersonalizedMovies();
    });
  }

  void _initializeMovieData() {
    trendingMovies = Api().getTrendingMovies();
    upComingMovies = Api().getUpcomingMovies();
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
          // Sonuçları filtrele - boş veya null posterpath'li filmleri kaldır
          _searchResults = (results ?? [])
              .where((movie) =>
                  movie.title != null && movie.title!.toLowerCase().contains(query.toLowerCase()))
              .toList();
          _isSearchLoading = false;
        });
      }
    } catch (e) {
      if (mounted && _lastSearchQuery == query) {
        setState(() {
          _searchResults = [];
          _isSearchLoading = false;
        });
        _showErrorMessage('Arama sırasında bir hata oluştu');
      }
    }
  }

  void _showErrorMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: Duration(seconds: 3),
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      drawer: _buildDrawer(context),
      body: _isSearching ? _buildSearchBody() : _buildMainBody(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      leading: Builder(
        builder: (context) => IconButton(
          onPressed: () => Scaffold.of(context).openDrawer(),
          icon: const Icon(Icons.menu_rounded, color: ProjectColors.textPrimary),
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
          icon: const Icon(Icons.calendar_month_rounded, color: ProjectColors.textPrimary),
        ),
      ],
      title: _isSearching
          ? _buildSearchField()
          : ShaderMask(
              shaderCallback: (bounds) => LinearGradient(
                colors: const [Color(0xFF8B5CF6), Color(0xFF22D3EE)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ).createShader(bounds),
              child: Text(
                'Filmexplore',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
            ),
      elevation: 0,
      backgroundColor: ProjectColors.surface,
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: ProjectColors.scaffoldBgColor,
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
                Text(
                  'Filmexplore',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                ListTile(
                  leading: const Icon(Icons.settings_rounded, color: ProjectColors.textPrimary),
                  title: Text(
                    'Ayarlar',
                    style: TextStyle(color: ProjectColors.textPrimary, fontSize: 16),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    _showSettingsComingSoon(context);
                  },
                ),
                Divider(color: ProjectColors.border),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _launchURL(),
                icon: const Icon(Icons.info_rounded, color: Colors.white),
                label: Text(
                  'Uygulama Hakkında',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ProjectColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _launchURL() async {
    final Uri url = Uri.parse('https://github.com/halillcam/halillcam/blob/main/filmexplore_sss');
    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        _showErrorMessage('URL açılamadı');
      }
    } catch (e) {
      _showErrorMessage('Bir hata oluştu: $e');
    }
  }

  void _showSettingsComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Ayarlar sayfası yakında eklenecek',
          style: GoogleFonts.plusJakartaSans(fontSize: 14),
        ),
        backgroundColor: ProjectColors.warning,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Widget _buildSearchField() {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: ProjectColors.surfaceHigh,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ProjectColors.border, width: 1),
      ),
      child: TextField(
        controller: _searchController,
        autofocus: true,
        style: GoogleFonts.roboto(color: ProjectColors.textPrimary, fontSize: 14),
        decoration: InputDecoration(
          hintText: 'Film ara...',
          hintStyle: GoogleFonts.roboto(color: ProjectColors.textSecondary, fontSize: 14),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          prefixIcon: Icon(Icons.search_rounded, color: ProjectColors.textSecondary, size: 20),
        ),
        onChanged: _onSearchChanged,
      ),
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
            Text(
              'Aranıyor...',
              style: GoogleFonts.roboto(
                color: ProjectColors.textSecondary,
                fontSize: 16,
              ),
            ),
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
            Text(
              'Film aramak için yukarıdaki alana yazın',
              style: GoogleFonts.roboto(
                color: ProjectColors.textSecondary,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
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
            Text(
              'Aradığınız filme ait sonuç bulunamadı',
              style: GoogleFonts.roboto(
                color: ProjectColors.textSecondary,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Farklı bir arama terimi deneyin',
              style: GoogleFonts.roboto(
                color: ProjectColors.textSecondary,
                fontSize: 14,
              ),
            ),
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
      child: movie.posterPath != null
          ? Image.network(
              'https://image.tmdb.org/secure/t/p/w200${movie.posterPath}',
              width: 60,
              height: 90,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => _buildPosterPlaceholder(),
            )
          : _buildPosterPlaceholder(),
    );
  }

  Widget _buildPosterPlaceholder() {
    return Container(
      width: 60,
      height: 90,
      decoration: BoxDecoration(
        color: ProjectColors.surfaceHigh,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(Icons.movie, color: ProjectColors.textSecondary, size: 30),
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
                    _buildSectionTitle('Size Özel'),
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
            _buildSection('Trend Filmler', trendingMovies, MoviesSlider.new),
            const SizedBox(height: 32),
            // Yakında Çıkacak Filmler
            _buildSection('Yakında Çıkacak Filmler', upComingMovies, MoviesSlider.new),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return ShaderMask(
      shaderCallback: (bounds) => LinearGradient(
        colors: const [Color(0xFF8B5CF6), Color(0xFF22D3EE)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(bounds),
      child: Text(
        title,
        style: GoogleFonts.plusJakartaSans(
          fontSize: 26,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildSection(String title, Future<List<Movie>?> future,
      Widget Function({required AsyncSnapshot snapshot}) sliderBuilder) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(title),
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
  }
}
