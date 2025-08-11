import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:movieflix/models/movie_detail_model.dart';
import 'package:movieflix/models/movie_model.dart';

class ApiService {
  static const String baseUrl = 'https://movies-api.nomadcoders.workers.dev';
  static const String popular = 'popular';
  static const String nowPlaying = 'now-playing';
  static const String comingSoon = 'coming-soon';

  static Future<List<MovieModel>> getMovies(String listType) async {
    List<MovieModel> moviesInstances = [];
    final url = Uri.parse('$baseUrl/$listType');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final moviesInfo = jsonDecode(response.body);
      List<dynamic> movies = moviesInfo['results'];
      for (var movie in movies) {
        moviesInstances.add(MovieModel.fromJson(movie));
      }
      return moviesInstances;
    } else {
      throw Exception('Failed to load popular movies');
    }
  }

  static Future<MovieDetailModel> getMovieById(int id) async {
    final url = Uri.parse('$baseUrl/movie?id=$id');
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final movie = jsonDecode(response.body);
      return MovieDetailModel.fromJson(movie);
    } else {
      throw Exception('Failed to load movie details');
    }
  }
}
