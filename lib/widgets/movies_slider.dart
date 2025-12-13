import 'package:filmexplore/colors.dart';
import 'package:filmexplore/views/details_screen.dart';
import 'package:filmexplore/widgets/constant.dart';
import 'package:flutter/material.dart';

class MoviesSlider extends StatelessWidget {
  const MoviesSlider({
    super.key,
    required this.snapshot,
  });
  final AsyncSnapshot snapshot;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      width: double.infinity,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          shrinkWrap: true,
          itemCount: snapshot.data?.length ?? 0,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => DetailsScreen(
                        movie: snapshot.data[index],
                      ),
                    ),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [ProjectColors.surfaceHigh, ProjectColors.surface],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: ProjectColors.border, width: 1.2),
                    boxShadow: const [
                      BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 3)),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.network(
                      '${Constant.imagePath}${snapshot.data![index].posterPath}',
                      filterQuality: FilterQuality.high,
                      fit: BoxFit.cover,
                      height: 220,
                      width: 150,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: ProjectColors.surfaceHigh,
                        child: const Icon(Icons.broken_image,
                            color: ProjectColors.textSecondary, size: 40),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
    );
  }
}
