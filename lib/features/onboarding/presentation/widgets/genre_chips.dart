import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/features/movies/data/models/genre.dart';
import 'package:flutter/material.dart';

class GenreChips extends StatelessWidget {
  const GenreChips({
    super.key,
    required this.genres,
    required this.selected,
    required this.onToggle,
  });

  final List<Genre> genres;
  final Set<int> selected;
  final ValueChanged<int> onToggle;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        for (final genre in genres)
          FilterChip(
            label: Text(genre.name),
            selected: selected.contains(genre.id),
            onSelected: (_) => onToggle(genre.id),
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.sm),
          ),
      ],
    );
  }
}
