import 'package:filmexplore/models/movie.dart';
import 'package:filmexplore/api/api.dart';
import 'package:filmexplore/views/calendar_view.dart';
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
  //my dio codes
  /* late final IMovieService _movieService;
  List<MovieDBService>? _items;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _movieService = MovieService();
    getServiceItems();
  }

  void changeLoading() {
    setState(() {
      _isLoading = !_isLoading; // tersini yap demektir yani true at
    });
  }

  Future<void> getServiceItems() async {
    changeLoading();
    _items = await _movieService.getItemToService();
  }*/

  late Future<List<Movie>?> trendingMovies;
  late Future<List<Movie>?> topRatedMovies;
  late Future<List<Movie>?> upComingMovies;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    trendingMovies = Api().getTrendingMovies();
    topRatedMovies = Api().getTopRatedMovies();
    upComingMovies = Api().getUpcomingMovies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => CalendarView()));
              },
              icon: SizedBox.shrink(child: Icon(Icons.calendar_month_rounded)))
        ],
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
              SizedBox(
                  child: FutureBuilder(
                      future: trendingMovies,
                      builder: (context, snapshot) {
                        if (snapshot.hasError) {
                          return Center(
                            child: Text(snapshot.error.toString()),
                          );
                        } else if (snapshot.hasData) {
                          final data = snapshot.data;
                          return TrendingSlider(
                            snapshot: snapshot,
                          );
                        } else {
                          return Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                      })),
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
              SizedBox(
                  child: FutureBuilder(
                      future: topRatedMovies,
                      builder: (context, snapshot) {
                        if (snapshot.hasError) {
                          return Center(
                            child: Text(snapshot.error.toString()),
                          );
                        } else if (snapshot.hasData) {
                          final data = snapshot.data;
                          return MoviesSlider(
                            snapshot: snapshot,
                          );
                        } else {
                          return Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                      })),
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
              SizedBox(
                  child: FutureBuilder(
                      future: upComingMovies,
                      builder: (context, snapshot) {
                        if (snapshot.hasError) {
                          return Center(
                            child: Text(snapshot.error.toString()),
                          );
                        } else if (snapshot.hasData) {
                          final data = snapshot.data;
                          return MoviesSlider(
                            snapshot: snapshot,
                          );
                        } else {
                          return Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                      })),
            ],
          ),
        ),
      ),
    );
  }
}
