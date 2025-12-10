<<<<<<< HEAD
=======
import 'package:filmexplore/colors.dart';
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
import 'package:filmexplore/models/movie.dart';
import 'package:filmexplore/api/api.dart';
import 'package:filmexplore/views/calendar_view.dart';
import 'package:filmexplore/views/details_screen.dart';
import 'package:filmexplore/widgets/movies_slider.dart';
import 'package:filmexplore/widgets/trending_Slider.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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
  late Future<List<Movie>?> topRatedMovies;
  late Future<List<Movie>?> upComingMovies;

  @override
  void initState() {
    super.initState();
    _initializeMovieData();
  }

  void _initializeMovieData() {
    trendingMovies = Api().getTrendingMovies();
    topRatedMovies = Api().getTopRatedMovies();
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
      setState(() {
        _searchResults = null;
        _isSearchLoading = false;
        _lastSearchQuery = '';
      });
      return;
    }

    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      if (query.trim() != _lastSearchQuery && mounted) {
        _performSearch(query.trim());
      }
    });
  }

  Future<void> _performSearch(String query) async {
    if (query.isEmpty || !mounted) return;

    setState(() {
      _isSearchLoading = true;
      _lastSearchQuery = query;
    });

    try {
      final results = await Api().searchMovies(query);
      if (mounted) {
        setState(() {
          _searchResults = results ?? [];
          _isSearchLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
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
<<<<<<< HEAD
        backgroundColor: Colors.red,
=======
        backgroundColor: ProjectColors.danger,
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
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
<<<<<<< HEAD
      body: _isSearching ? _buildSearchBody() : _buildMainBody(),
=======
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [ProjectColors.scaffoldBgColor, Color(0xFF0D172A)],
          ),
        ),
        child: _isSearching ? _buildSearchBody() : _buildMainBody(),
      ),
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
<<<<<<< HEAD
      leading: IconButton(onPressed: () {}, icon: Icon(Icons.more_horiz_outlined)),
      actions: [
        IconButton(
          onPressed: _toggleSearch,
          icon: Icon(_isSearching ? Icons.close : Icons.search_rounded),
=======
      leading: IconButton(
        onPressed: () {},
        icon: const Icon(Icons.menu_rounded, color: ProjectColors.textPrimary),
      ),
      actions: [
        IconButton(
          onPressed: _toggleSearch,
          icon: Icon(
            _isSearching ? Icons.close : Icons.search_rounded,
            color: ProjectColors.textPrimary,
          ),
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
        ),
        IconButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => CalendarView()),
          ),
<<<<<<< HEAD
          icon: Icon(Icons.calendar_month_rounded),
=======
          icon: const Icon(Icons.calendar_month_rounded, color: ProjectColors.textPrimary),
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
        ),
      ],
      title: _isSearching
          ? _buildSearchField()
          : Text(
              'Filmexplore',
<<<<<<< HEAD
              style: GoogleFonts.alkatra(color: Colors.red),
            ),
      elevation: 0,
      backgroundColor: Colors.transparent,
=======
              style: GoogleFonts.plusJakartaSans(
                color: ProjectColors.textPrimary,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.2,
              ),
            ),
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
    );
  }

  Widget _buildSearchField() {
<<<<<<< HEAD
    return TextField(
      controller: _searchController,
      autofocus: true,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: 'Film ara...',
        hintStyle: TextStyle(color: Colors.white54),
        border: InputBorder.none,
      ),
      onChanged: _onSearchChanged,
=======
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(
          colors: [ProjectColors.surfaceHigh, ProjectColors.scaffoldBgColor],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: TextField(
        controller: _searchController,
        autofocus: true,
        style: const TextStyle(color: ProjectColors.textPrimary),
        cursorColor: ProjectColors.primary,
        decoration: InputDecoration(
          hintText: 'Film ara...',
          prefixIcon: const Icon(Icons.search, color: ProjectColors.textSecondary),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        ),
        onChanged: _onSearchChanged,
      ),
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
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
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
<<<<<<< HEAD
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text(
            'Aranıyor...',
            style: TextStyle(color: Colors.white54, fontSize: 16),
=======
          const CircularProgressIndicator(color: ProjectColors.primary),
          const SizedBox(height: 16),
          Text(
            'Aranıyor...',
            style: TextStyle(color: ProjectColors.textSecondary, fontSize: 16),
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
          ),
        ],
      ),
    );
  }

  Widget _buildEmptySearchState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
<<<<<<< HEAD
          Icon(Icons.search, size: 64, color: Colors.white54),
          SizedBox(height: 16),
          Text(
            'Film aramak için yukarıdaki alana yazın',
            style: TextStyle(color: Colors.white54, fontSize: 16),
=======
          const Icon(Icons.search, size: 64, color: ProjectColors.textSecondary),
          const SizedBox(height: 16),
          Text(
            'Film aramak için yukarıdaki alana yazın',
            style: TextStyle(color: ProjectColors.textSecondary, fontSize: 16),
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildNoResultsState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
<<<<<<< HEAD
          Icon(Icons.movie_outlined, size: 64, color: Colors.white54),
          SizedBox(height: 16),
          Text(
            'Aradığınız filme ait sonuç bulunamadı',
            style: TextStyle(color: Colors.white54, fontSize: 16),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8),
          Text(
            'Farklı bir arama terimi deneyin',
            style: TextStyle(color: Colors.white38, fontSize: 14),
=======
          const Icon(Icons.movie_outlined, size: 64, color: ProjectColors.textSecondary),
          const SizedBox(height: 16),
          Text(
            'Aradığınız filme ait sonuç bulunamadı',
            style: TextStyle(color: ProjectColors.textSecondary, fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Farklı bir arama terimi deneyin',
            style: TextStyle(color: ProjectColors.textSecondary, fontSize: 14),
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults() {
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: _searchResults!.length,
      itemBuilder: (context, index) {
        final movie = _searchResults![index];
        return _buildMovieCard(movie);
      },
    );
  }

  Widget _buildMovieCard(Movie movie) {
    return Card(
<<<<<<< HEAD
      color: Colors.grey[900],
      margin: EdgeInsets.only(bottom: 12),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => _navigateToDetails(movie),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(12),
=======
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () => _navigateToDetails(movie),
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildMoviePoster(movie),
<<<<<<< HEAD
              SizedBox(width: 12),
=======
              const SizedBox(width: 16),
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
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
<<<<<<< HEAD
      borderRadius: BorderRadius.circular(8),
      child: movie.posterPath != null
          ? Image.network(
              'https://image.tmdb.org/secure/t/p/w200${movie.posterPath}',
              width: 60,
              height: 90,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => _buildPosterPlaceholder(),
            )
          : _buildPosterPlaceholder(),
=======
      borderRadius: BorderRadius.circular(10),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: ProjectColors.border, width: 1),
          boxShadow: const [
            BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 2)),
          ],
        ),
        child: movie.posterPath != null
            ? Image.network(
                'https://image.tmdb.org/secure/t/p/w200${movie.posterPath}',
                width: 60,
                height: 90,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => _buildPosterPlaceholder(),
              )
            : _buildPosterPlaceholder(),
      ),
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
    );
  }

  Widget _buildPosterPlaceholder() {
    return Container(
      width: 60,
      height: 90,
<<<<<<< HEAD
      color: Colors.grey[700],
      child: Icon(Icons.movie, color: Colors.white54, size: 30),
=======
      decoration: BoxDecoration(
        color: ProjectColors.surfaceHigh,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: ProjectColors.border, width: 1),
      ),
      child: const Icon(Icons.movie, color: ProjectColors.textSecondary, size: 30),
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
    );
  }

  Widget _buildMovieInfo(Movie movie) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          movie.title ?? 'Bilinmeyen Film',
          style: TextStyle(
<<<<<<< HEAD
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
=======
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: ProjectColors.cardTextColor,
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        if (movie.releaseDate != null) ...[
<<<<<<< HEAD
          SizedBox(height: 4),
          Text(
            movie.releaseDate!,
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
        if (movie.overview != null) ...[
          SizedBox(height: 8),
          Text(
            movie.overview!,
            style: TextStyle(color: Colors.white54, fontSize: 13),
=======
          SizedBox(height: 6),
          Text(
            movie.releaseDate!,
            style: TextStyle(color: ProjectColors.cardTextColor.withOpacity(0.7), fontSize: 13),
          ),
        ],
        if (movie.overview != null) ...[
          SizedBox(height: 10),
          Text(
            movie.overview!,
            style: TextStyle(color: ProjectColors.cardTextColor.withOpacity(0.5), fontSize: 14),
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ],
    );
  }

  Widget _buildRatingBadge(Movie movie) {
    if (movie.voteAverage == null) return SizedBox.shrink();

    return Container(
<<<<<<< HEAD
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _getRatingColor(movie.voteAverage!),
        borderRadius: BorderRadius.circular(12),
=======
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            _getRatingColor(movie.voteAverage!).withOpacity(0.24),
            ProjectColors.surfaceHigh.withOpacity(0.7)
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: ProjectColors.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: _getRatingColor(movie.voteAverage!).withOpacity(0.35),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
<<<<<<< HEAD
          Icon(Icons.star, color: Colors.white, size: 12),
          SizedBox(width: 2),
          Text(
            movie.voteAverage!.toStringAsFixed(1),
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 12,
=======
          const Icon(Icons.star, color: ProjectColors.ratingColor, size: 18),
          const SizedBox(width: 4),
          Text(
            movie.voteAverage!.toStringAsFixed(1),
            style: TextStyle(
              color: ProjectColors.cardTextColor,
              fontWeight: FontWeight.bold,
              fontSize: 15,
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
            ),
          ),
        ],
      ),
    );
  }

  Color _getRatingColor(double rating) {
<<<<<<< HEAD
    if (rating >= 7.0) return Colors.green;
    if (rating >= 5.0) return Colors.orange;
    return Colors.red;
=======
    if (rating >= 7.5) return ProjectColors.success;
    if (rating >= 6.0) return ProjectColors.warning;
    return ProjectColors.danger;
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
  }

  Widget _buildMainBody() {
    return SingleChildScrollView(
<<<<<<< HEAD
      physics: BouncingScrollPhysics(),
=======
      physics: const BouncingScrollPhysics(),
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection('Trend Filmler', trendingMovies, TrendingSlider.new),
<<<<<<< HEAD
            SizedBox(height: 32),
            _buildSection('Populer Filmler', topRatedMovies, MoviesSlider.new),
            SizedBox(height: 32),
=======
            const SizedBox(height: 32),
            _buildSection('Populer Filmler', topRatedMovies, MoviesSlider.new),
            const SizedBox(height: 32),
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
            _buildSection('Yakında çıkacak filmler', upComingMovies, MoviesSlider.new),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, Future<List<Movie>?> future,
      Widget Function({required AsyncSnapshot snapshot}) sliderBuilder) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
<<<<<<< HEAD
          style: GoogleFonts.aBeeZee(fontSize: 25, color: Colors.amber),
        ),
        SizedBox(height: 32),
=======
          style: GoogleFonts.plusJakartaSans(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: ProjectColors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          height: 4,
          width: 60,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [ProjectColors.primary, ProjectColors.secondary],
            ),
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
        ),
        const SizedBox(height: 24),
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
        FutureBuilder(
          future: future,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(
                child: Column(
                  children: [
<<<<<<< HEAD
                    Icon(Icons.error_outline, color: Colors.red, size: 48),
                    SizedBox(height: 8),
                    Text(
                      'Bir hata oluştu',
                      style: TextStyle(color: Colors.red),
=======
                    const Icon(Icons.error_outline, color: ProjectColors.danger, size: 48),
                    const SizedBox(height: 8),
                    Text(
                      'Bir hata oluştu',
                      style: TextStyle(color: ProjectColors.danger),
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
                    ),
                  ],
                ),
              );
            } else if (snapshot.hasData) {
              return sliderBuilder(snapshot: snapshot);
            } else {
<<<<<<< HEAD
              return Center(child: CircularProgressIndicator());
=======
              return const Center(
                child: CircularProgressIndicator(color: ProjectColors.primary),
              );
>>>>>>> a14a0b5 (UI güncellemesi yapıldı buglar fixlendi)
            }
          },
        ),
      ],
    );
  }
}
