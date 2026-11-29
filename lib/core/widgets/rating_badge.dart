import 'package:filmexplore/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Yıldız + puan rozeti. [onImage] true ise koyu yarı saydam zemin kullanır.
class RatingBadge extends StatelessWidget {
  const RatingBadge({super.key, required this.rating, this.onImage = false});

  final double rating;
  final bool onImage;

  @override
  Widget build(BuildContext context) {
    if (rating <= 0) return const SizedBox.shrink();
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.star_rounded, size: 16, color: AppColors.rating),
        const SizedBox(width: 2),
        Text(
          rating.toStringAsFixed(1),
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: onImage ? Colors.white : null,
          ),
        ),
      ],
    );
    if (!onImage) return content;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
        child: content,
      ),
    );
  }
}
