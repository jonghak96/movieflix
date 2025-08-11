import 'package:flutter/material.dart';
import 'package:movieflix/models/movie_detail_model.dart';
import 'package:movieflix/services/api_service.dart';

class DetailScreen extends StatefulWidget {
  final int id;
  final String title;
  const DetailScreen({super.key, required this.id, required this.title});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late Future<MovieDetailModel> movieDetails;

  @override
  void initState() {
    super.initState();
    movieDetails = ApiService.getMovieById(widget.id);
  }

  String getGenres(List<Map<String, dynamic>> genres) {
    var genresList = genres.map((genre) => genre['name']).toList();
    return genresList.join(', ');
  }

  List<int> getStars(double rating) {
    int fullStars = (rating / 2).toInt();
    bool halfStars = (rating % 2).toInt() != 0;

    List<int> stars = [
      for (var i = 0; i < fullStars; i++) 2,
      if (halfStars) 1,
      for (var i = fullStars + (halfStars ? 1 : 0); i < 5; i++) 0,
    ];
    return stars;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.black,
      appBar: AppBar(
        centerTitle: false,
        foregroundColor: Colors.white,
        backgroundColor: Colors.transparent,
        title: Text(
          'Back to list',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
        ),
      ),
      body: FutureBuilder(
        future: movieDetails,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            final movie = snapshot.data!;
            return Hero(
              tag: movie.id,
              child: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black,
                  image: DecorationImage(
                    fit: BoxFit.fill,
                    colorFilter: ColorFilter.mode(
                      Colors.black38,
                      BlendMode.darken,
                    ),
                    image: NetworkImage(
                      'https://image.tmdb.org/t/p/w500${movie.posterPath}',
                    ),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 300),
                        Text(
                          movie.title,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Row(
                          children: [
                            for (var star in getStars(movie.voteAverage))
                              if (star == 2)
                                Icon(Icons.star, color: Colors.yellow)
                              else if (star == 1)
                                Icon(Icons.star_half, color: Colors.yellow)
                              else
                                Icon(Icons.star_border, color: Colors.yellow),
                          ],
                        ),
                        Text(
                          '${movie.runtime}min | ${getGenres(movie.genres)}',
                          style: TextStyle(
                            color: Colors.white60,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 40),
                        Text(
                          'Storyline',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          movie.overview,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 200),
                      ],
                    ),
                  ),
                ),
              ),
            );
          } else if (snapshot.hasError) {
            return Text('Error: ${snapshot.error}');
          }
          return Center(child: CircularProgressIndicator(color: Colors.grey));
        },
      ),
      bottomNavigationBar: BottomAppBar(
        height: 90,
        color: Colors.transparent,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Container(
            alignment: Alignment.center,
            width: 300,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.yellow,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Buy Ticket',
              style: TextStyle(
                color: Colors.black,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
