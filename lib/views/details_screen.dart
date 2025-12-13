import 'package:filmexplore/colors.dart';
import 'package:filmexplore/models/movie.dart';
import 'package:filmexplore/api/api.dart';
import 'package:filmexplore/controllers/localization_controller.dart';
import 'package:filmexplore/views/calendar_view.dart';
import 'package:filmexplore/widgets/constant.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key, required this.movie});

  final Movie movie;

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  late Movie _movie;
  late LocalizationController _localizationController;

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
      print('LocalizationController not found');
    }
  }

  Future<void> _fetchMovieDetails() async {
    if (_movie.id == null) return;
    final updatedMovie = await Api().getMovieDetails(_movie.id!);
    if (updatedMovie != null && mounted) {
      setState(() {
        _movie = updatedMovie;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: Container(
        decoration: const BoxDecoration(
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
          icon: const Icon(Icons.calendar_month_outlined, color: ProjectColors.textPrimary),
        ),
      ],
      backgroundColor: ProjectColors.surface,
      elevation: 0.5,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios, color: ProjectColors.textPrimary),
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
                SizedBox(height: 24),
                _buildOverviewSection(),
                SizedBox(height: 24),
                Center(
                  child: ElevatedButton.icon(
                    onPressed: () => _showDatePicker(context),
                    icon: const Icon(Icons.calendar_today, color: Colors.white),
                    label: Text(
                      localizationController.translate('add_to_calendar'),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ProjectColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4,
                    ),
                  ),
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
          gradient: const LinearGradient(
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
                const Icon(Icons.star, color: ProjectColors.ratingColor, size: 16),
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
          movie.overview ?? localizationController.translate('no_summary'),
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
        await _saveMovieToCalendar(selectedDate);
        _showSuccessMessage(context, selectedDate);
      }
    } catch (e) {
      final localizationController = Get.find<LocalizationController>();
      _showErrorMessage(context, localizationController.translate('date_error'));
    }
  }

  Future<void> _saveMovieToCalendar(DateTime selectedDate) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      String movieKey =
          movie.title?.hashCode.toString() ?? DateTime.now().millisecondsSinceEpoch.toString();

      await prefs.setString('movie_date_$movieKey', selectedDate.toIso8601String());
      await prefs.setString('movie_title_$movieKey', movie.title ?? '');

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

      print('Film başarıyla takvime eklendi: ${movie.title}');
    } catch (e) {
      print('Film kaydedilirken hata oluştu: $e');
      rethrow;
    }
  }

  void _showSuccessMessage(BuildContext context, DateTime date) {
    final localizationController = Get.find<LocalizationController>();
    final formattedDate = "${date.day}/${date.month}/${date.year}";
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(
              child: Obx(() => Text(
                    '${movie.title} ${localizationController.translate('movie_added')} $formattedDate',
                    style: TextStyle(color: Colors.white),
                  )),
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
}
