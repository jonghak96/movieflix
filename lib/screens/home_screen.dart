import 'package:flutter/material.dart';
import 'package:movieflix/models/movie_model.dart';
import 'package:movieflix/screens/movie_poster_widget.dart';
import 'package:movieflix/services/api_service.dart';

class HomeScreen extends StatelessWidget {
  static const String popular = 'popular';
  static const String nowPlaying = 'now-playing';
  static const String comingSoon = 'coming-soon';

  HomeScreen({super.key});

  final Future<List<MovieModel>> popularMovies = ApiService.getMovies(popular);
  final Future<List<MovieModel>> nowPlayingMovies = ApiService.getMovies(
    nowPlaying,
  );
  final Future<List<MovieModel>> comingSoonMovies = ApiService.getMovies(
    comingSoon,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(30, 100, 30, 30),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Popular Movies',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
              ),
              MoviePosterWidget(
                nowPlayingMovies: popularMovies,
                height: 200,
                imageWidth: 320,
                hasTitle: false,
              ),
              SizedBox(height: 20),
              const Text(
                'Now in Cinemas',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
              ),
              SizedBox(height: 10),
              MoviePosterWidget(
                nowPlayingMovies: nowPlayingMovies,
                height: 330,
                imageWidth: 160,
                hasTitle: true,
              ),
              SizedBox(height: 20),
              const Text(
                'Coming Soon',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
              ),
              SizedBox(height: 10),
              MoviePosterWidget(
                nowPlayingMovies: comingSoonMovies,
                height: 330,
                imageWidth: 160,
                hasTitle: true,
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
