import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:filmexplore/models/movie.dart';
import 'package:filmexplore/colors.dart';
import 'package:filmexplore/config/app_constants.dart';
import 'package:filmexplore/views/details_screen.dart';

/// Film kartı (list view'lerde kullanılır)
class MovieCardWidget extends StatelessWidget {
  final Movie movie;
  final VoidCallback? onTap;

  const MovieCardWidget({
    Key? key,
    required this.movie,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: ProjectColors.surface,
      margin: const EdgeInsets.only(bottom: AppConstants.appPadding),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusLarge),
        side: const BorderSide(color: ProjectColors.border, width: 1),
      ),
      child: InkWell(
        onTap: onTap ?? () => _navigateToDetails(context),
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusLarge),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.smallPadding),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPoster(),
              const SizedBox(width: AppConstants.appPadding),
              Expanded(child: _buildMovieInfo()),
              _buildRatingBadge(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPoster() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
      child: movie.posterPath != null
          ? Image.network(
              '${AppConstants.imageBaseUrl}${AppConstants.posterSize}${movie.posterPath}',
              width: AppConstants.posterWidth,
              height: AppConstants.posterHeight,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => _buildPosterPlaceholder(),
            )
          : _buildPosterPlaceholder(),
    );
  }

  Widget _buildPosterPlaceholder() {
    return Container(
      width: AppConstants.posterWidth,
      height: AppConstants.posterHeight,
      decoration: BoxDecoration(
        color: ProjectColors.surfaceHigh,
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
      ),
      child: Icon(
        Icons.movie,
        color: ProjectColors.textSecondary,
        size: 30,
      ),
    );
  }

  Widget _buildMovieInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          movie.title ?? 'Unknown',
          style: GoogleFonts.plusJakartaSans(
            color: ProjectColors.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: AppConstants.fontSizeLarge,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        if (movie.releaseDate != null) ...[
          const SizedBox(height: AppConstants.smallPadding),
          Text(
            _formatDate(movie.releaseDate!),
            style: GoogleFonts.roboto(
              color: ProjectColors.textSecondary,
              fontSize: AppConstants.fontSizeSmall,
            ),
          ),
        ],
        if (movie.overview != null) ...[
          const SizedBox(height: AppConstants.appPadding),
          Text(
            movie.overview!,
            style: GoogleFonts.roboto(
              color: ProjectColors.textSecondary,
              fontSize: AppConstants.fontSizeMedium,
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ],
    );
  }

  Widget _buildRatingBadge() {
    if (movie.voteAverage == null) return const SizedBox.shrink();

    final color = _getRatingColor(movie.voteAverage!);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.appPadding,
        vertical: AppConstants.smallPadding,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withOpacity(0.7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star_rounded, color: Colors.white, size: 14),
          const SizedBox(height: 2),
          Text(
            movie.voteAverage!.toStringAsFixed(1),
            style: GoogleFonts.roboto(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: AppConstants.fontSizeSmall,
            ),
          ),
        ],
      ),
    );
  }

  Color _getRatingColor(double rating) {
    if (rating >= AppConstants.ratingGood) return ProjectColors.success;
    if (rating >= AppConstants.ratingMedium) return ProjectColors.warning;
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

  void _navigateToDetails(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailsScreen(movie: movie),
      ),
    );
  }
}
