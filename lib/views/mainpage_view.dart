import 'package:filmexplore/widgets/movies_slider.dart';
import 'package:filmexplore/widgets/trending_Slider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MainpageView extends StatefulWidget {
  const MainpageView({super.key});

  @override
  State<MainpageView> createState() => _MainpageViewState();
}

class _MainpageViewState extends State<MainpageView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Filmexplore',
          style: TextStyle(fontSize: 20),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Trending Movies',
                style: GoogleFonts.aBeeZee(fontSize: 25),
              ),
              SizedBox(
                height: 32,
              ),
              TrendingSlider(),
              SizedBox(
                height: 32,
              ),
              Text(
                "Top rated Movies",
                style: GoogleFonts.aBeeZee(fontSize: 25),
              ),
              SizedBox(
                height: 32,
              ),
              MoviesSlider(),
              SizedBox(
                height: 32,
              ),
              Text(
                "Upcoming Movies",
                style: GoogleFonts.aBeeZee(fontSize: 25),
              ),
              SizedBox(
                height: 32,
              ),
             MoviesSlider(),
            ],
          ),
        ),
      ),
    );
  }
}




