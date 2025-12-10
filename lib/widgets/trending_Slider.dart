import 'package:carousel_slider/carousel_slider.dart';
import 'package:filmexplore/colors.dart';
import 'package:filmexplore/views/details_screen.dart';
import 'package:filmexplore/widgets/constant.dart';
import 'package:flutter/material.dart';

class TrendingSlider extends StatelessWidget {
  const TrendingSlider({
    super.key,
    required this.snapshot,
  });
  final AsyncSnapshot snapshot;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: CarouselSlider.builder(
        itemCount: snapshot.data.length,
        options: CarouselOptions(
          height: 320,
          autoPlay: true,
          viewportFraction: 0.58,
          enlargeCenterPage: true,
          pageSnapping: true,
          autoPlayCurve: Curves.fastOutSlowIn,
          autoPlayAnimationDuration: const Duration(seconds: 1),
        ),
        itemBuilder: (context, itemIndex, pageViewIndex) {
          return GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => DetailsScreen(
                    movie: snapshot.data[itemIndex],
                  ),
                ),
              );
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [ProjectColors.surfaceHigh, ProjectColors.surface],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: ProjectColors.border, width: 1.2),
                  boxShadow: const [
                    BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(0, 3)),
                  ],
                ),
                child: Image.network(
                  '${Constant.imagePath}${snapshot.data[itemIndex].posterPath}',
                  filterQuality: FilterQuality.high,
                  fit: BoxFit.cover,
                  width: 320,
                  height: 320,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: ProjectColors.surfaceHigh,
                    child: const Icon(Icons.broken_image,
                        color: ProjectColors.textSecondary, size: 50),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
