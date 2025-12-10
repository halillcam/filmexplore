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
      body: _isSearching ? _buildSearchBody() : _buildMainBody(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      leading: IconButton(onPressed: () {}, icon: Icon(Icons.more_horiz_outlined)),
      actions: [
        IconButton(
          onPressed: _toggleSearch,
          icon: Icon(_isSearching ? Icons.close : Icons.search_rounded),
        ),
        IconButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => CalendarView()),
          ),
          icon: Icon(Icons.calendar_month_rounded),
        ),
      ],
      title: _isSearching
          ? _buildSearchField()
          : Text(
              'Filmexplore',
              style: GoogleFonts.alkatra(color: Colors.red),
            ),
      elevation: 0,
      backgroundColor: Colors.transparent,
    );
  }

  Widget _buildSearchField() {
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
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text(
            'Aranıyor...',
            style: TextStyle(color: Colors.white54, fontSize: 16),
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
          Icon(Icons.search, size: 64, color: Colors.white54),
          SizedBox(height: 16),
          Text(
            'Film aramak için yukarıdaki alana yazın',
            style: TextStyle(color: Colors.white54, fontSize: 16),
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
      color: Colors.grey[900],
      margin: EdgeInsets.only(bottom: 12),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => _navigateToDetails(movie),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildMoviePoster(movie),
              SizedBox(width: 12),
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
    );
  }

  Widget _buildPosterPlaceholder() {
    return Container(
      width: 60,
      height: 90,
      color: Colors.grey[700],
      child: Icon(Icons.movie, color: Colors.white54, size: 30),
    );
  }

  Widget _buildMovieInfo(Movie movie) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          movie.title ?? 'Bilinmeyen Film',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        if (movie.releaseDate != null) ...[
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
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _getRatingColor(movie.voteAverage!),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star, color: Colors.white, size: 12),
          SizedBox(width: 2),
          Text(
            movie.voteAverage!.toStringAsFixed(1),
            style: TextStyle(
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
    if (rating >= 7.0) return Colors.green;
    if (rating >= 5.0) return Colors.orange;
    return Colors.red;
  }

  Widget _buildMainBody() {
    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection('Trend Filmler', trendingMovies, TrendingSlider.new),
            SizedBox(height: 32),
            _buildSection('Populer Filmler', topRatedMovies, MoviesSlider.new),
            SizedBox(height: 32),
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
          style: GoogleFonts.aBeeZee(fontSize: 25, color: Colors.amber),
        ),
        SizedBox(height: 32),
        FutureBuilder(
          future: future,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(
                child: Column(
                  children: [
                    Icon(Icons.error_outline, color: Colors.red, size: 48),
                    SizedBox(height: 8),
                    Text(
                      'Bir hata oluştu',
                      style: TextStyle(color: Colors.red),
                    ),
                  ],
                ),
              );
            } else if (snapshot.hasData) {
              return sliderBuilder(snapshot: snapshot);
            } else {
              return Center(child: CircularProgressIndicator());
            }
          },
        ),
      ],
    );
  }
}
