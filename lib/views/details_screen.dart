import 'package:filmexplore/colors.dart';
import 'package:filmexplore/models/movie.dart';
import 'package:filmexplore/widgets/constant.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, required this.movie});
  final Movie movie;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          '${movie.title}',
          style: GoogleFonts.belleza(fontSize: 17, fontWeight: FontWeight.w600),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            leading: Text(''),
            backgroundColor: ProjectColors.scaffoldBgColor,
            expandedHeight: 500,
            pinned: true,
            floating: true,
            flexibleSpace: FlexibleSpaceBar(
              /*title: Text(
                movie.title.toString(),
                style: GoogleFonts.belleza(fontSize: 17, fontWeight: FontWeight.w600),
              ),*/
              background: ClipRRect(
                borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(24), bottomRight: Radius.circular(24)),
                child: Image.network("${Constant.imagePath}${movie.posterPath}",
                    filterQuality: FilterQuality.high, fit: BoxFit.fill),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                // crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Overview',
                    style: GoogleFonts.openSans(fontSize: 30, fontWeight: FontWeight.w800),
                  ),
                  Divider(),
                  SizedBox(
                    height: 16,
                  ),
                  Text("${movie.overview}",
                      style: GoogleFonts.roboto(fontSize: 25, fontWeight: FontWeight.w400)),
                  SizedBox(
                    height: 16,
                  ),
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                              borderRadius: BorderRadius.circular(10)),
                          child: Row(
                            children: [
                              Text(
                                'Release date : ',
                                style:
                                    GoogleFonts.roboto(fontSize: 17, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                "${movie.releaseDate}",
                                style:
                                    GoogleFonts.roboto(fontSize: 17, fontWeight: FontWeight.bold),
                              )
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                              borderRadius: BorderRadius.circular(10)),
                          child: Row(
                            children: [
                              Text(
                                'Rating',
                                style:
                                    GoogleFonts.roboto(fontSize: 17, fontWeight: FontWeight.bold),
                              ),
                              Icon(
                                Icons.star,
                                color: Colors.amber,
                              ),
                              Text(
                                "${movie.voteAverage?.toStringAsFixed(1)}/10",
                                style:
                                    GoogleFonts.roboto(fontSize: 13, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  ElevatedButton(
                      onPressed: () {
                        showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime.now(),
                            lastDate: DateTime(2030));
                      },
                      child: Text("Add to Calendar")),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
