import 'package:filmexplore/api/api.dart';
import 'package:filmexplore/colors.dart';
import 'package:filmexplore/controllers/localization_controller.dart';
import 'package:filmexplore/controllers/theme_controller.dart';
import 'package:filmexplore/models/movie.dart';
import 'package:filmexplore/views/details_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class ActorDetailsDialog extends StatefulWidget {
  final Cast actor;

  const ActorDetailsDialog({super.key, required this.actor});

  @override
  State<ActorDetailsDialog> createState() => _ActorDetailsDialogState();
}

class _ActorDetailsDialogState extends State<ActorDetailsDialog> {
  final LocalizationController _localizationController = Get.find<LocalizationController>();
  final ThemeController _themeController = Get.find<ThemeController>();

  Map<String, dynamic>? _actorDetails;
  List<Movie> _actorMovies = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadActorData();
  }

  Future<void> _loadActorData() async {
    if (widget.actor.id == null) {
      setState(() {
        _error = _localizationController.translate('actor_info_error');
        _isLoading = false;
      });
      return;
    }

    try {
      final api = Api();
      final details = await api.getActorDetails(widget.actor.id!);
      final movies = await api.getActorMovies(widget.actor.id!);

      if (mounted) {
        setState(() {
          _actorDetails = details;
          _actorMovies = movies.where((m) => m.posterPath != null).take(10).toList();
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = _localizationController.translate('actor_info_error');
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => Dialog(
          backgroundColor: ProjectColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: ProjectColors.border, width: 1),
          ),
          child: Container(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.8,
              maxWidth: MediaQuery.of(context).size.width * 0.9,
            ),
            child: _isLoading
                ? _buildLoadingState()
                : _error != null
                    ? _buildErrorState()
                    : _buildContent(),
          ),
        ));
  }

  Widget _buildLoadingState() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(ProjectColors.primary),
          ),
          const SizedBox(height: 20),
          Text(
            _localizationController.translate('loading_actor_info'),
            style: GoogleFonts.roboto(
              color: ProjectColors.textSecondary,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Container(
      padding: const EdgeInsets.all(30),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_outline, color: ProjectColors.danger, size: 48),
          const SizedBox(height: 16),
          Text(
            _error ?? _localizationController.translate('error_occurred'),
            style: GoogleFonts.roboto(
              color: ProjectColors.textPrimary,
              fontSize: 16,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            style: ElevatedButton.styleFrom(
              backgroundColor: ProjectColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              _localizationController.translate('ok'),
              style: GoogleFonts.plusJakartaSans(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildHeader(),
        Flexible(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildActorInfo(),
                const SizedBox(height: 24),
                if (_actorDetails?['biography'] != null &&
                    (_actorDetails!['biography'] as String).isNotEmpty)
                  _buildBiographySection(),
                const SizedBox(height: 24),
                if (_actorMovies.isNotEmpty) _buildMoviesSection(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [ProjectColors.primary, ProjectColors.secondary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          if (widget.actor.profilePath != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                'https://image.tmdb.org/t/p/w200${widget.actor.profilePath}',
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
          if (widget.actor.profilePath != null) const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.actor.name ?? 'Unknown',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                if (widget.actor.character != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    widget.actor.character!,
                    style: GoogleFonts.roboto(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ],
            ),
          ),
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildActorInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_actorDetails?['birthday'] != null) ...[
          _buildInfoRow(
            Icons.cake_rounded,
            _localizationController.translate('birthday'),
            _formatDate(_actorDetails!['birthday']),
          ),
          const SizedBox(height: 12),
        ],
        if (_actorDetails?['place_of_birth'] != null) ...[
          _buildInfoRow(
            Icons.place_rounded,
            _localizationController.translate('birth_place'),
            _actorDetails!['place_of_birth'],
          ),
          const SizedBox(height: 12),
        ],
        if (_actorDetails?['known_for_department'] != null) ...[
          _buildInfoRow(
            Icons.movie_filter_rounded,
            _localizationController.translate('known_for'),
            _actorDetails!['known_for_department'],
          ),
        ],
      ],
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: ProjectColors.primary, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.roboto(
                  fontSize: 12,
                  color: ProjectColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: GoogleFonts.roboto(
                  fontSize: 14,
                  color: ProjectColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBiographySection() {
    final biography = _actorDetails!['biography'] as String;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _localizationController.translate('biography'),
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: _themeController.isDarkMode.value
                ? ProjectColors.primary
                : ProjectColors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: ProjectColors.surfaceHigh,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: ProjectColors.border),
          ),
          child: Text(
            biography,
            style: GoogleFonts.roboto(
              fontSize: 14,
              color: ProjectColors.textPrimary,
              height: 1.6,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMoviesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _localizationController.translate('actor_movies'),
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: _themeController.isDarkMode.value
                ? ProjectColors.primary
                : ProjectColors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 180,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _actorMovies.length,
            itemBuilder: (context, index) {
              final movie = _actorMovies[index];
              return _buildMovieCard(movie);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMovieCard(Movie movie) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).pop(); // Dialog'u kapat
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailsScreen(movie: movie),
          ),
        );
      },
      child: Container(
        width: 110,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                'https://image.tmdb.org/t/p/w200${movie.posterPath}',
                width: 110,
                height: 140,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              movie.title ?? 'Unknown',
              style: GoogleFonts.roboto(
                fontSize: 12,
                color: ProjectColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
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
}
