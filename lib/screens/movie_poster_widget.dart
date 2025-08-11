import 'package:flutter/material.dart';
import 'package:movieflix/models/movie_model.dart';
import 'package:movieflix/screens/detail_screen.dart';

class MoviePosterWidget extends StatelessWidget {
  final double height;
  final double imageWidth;
  final bool hasTitle;

  const MoviePosterWidget({
    super.key,
    required this.height,
    required this.imageWidth,
    required this.hasTitle,
    required this.nowPlayingMovies,
  });

  final Future<List<MovieModel>> nowPlayingMovies;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: FutureBuilder(
        future: nowPlayingMovies,
        builder: (context, asyncSnapshot) {
          return ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: asyncSnapshot.data?.length ?? 0,
            itemBuilder: (context, index) {
              return SizedBox(
                width: imageWidth,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          PageRouteBuilder(
                            transitionDuration: const Duration(
                              // milliseconds: 500,
                            ),
                            pageBuilder: (context, _, __) {
                              return FadeTransition(
                                opacity: Tween<double>(begin: 0.0, end: 1.0)
                                    .animate(
                                      CurvedAnimation(
                                        parent: ModalRoute.of(
                                          context,
                                        )!.animation!,
                                        curve: Curves.easeIn,
                                      ),
                                    ),
                                child: DetailScreen(
                                  id: asyncSnapshot.data?[index].id ?? 0,
                                  title: asyncSnapshot.data?[index].title ?? '',
                                ),
                              );
                            },
                          ),
                          // MaterialPageRoute(
                          //   builder: (context) {
                          //     return DetailScreen(
                          //       id: asyncSnapshot.data?[index].id ?? 0,
                          //       title: asyncSnapshot.data?[index].title ?? '',
                          //     );
                          //   },
                          // ),
                        );
                      },
                      child: Hero(
                        tag:
                            '${hasTitle ? '' : 's'}${asyncSnapshot.data?[index].id}',
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          clipBehavior: Clip.hardEdge,
                          child: Image.network(
                            'https://image.tmdb.org/t/p/w500${hasTitle ? (asyncSnapshot.data?[index].posterPath) : (asyncSnapshot.data?[index].backdropPath)}',
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    if (hasTitle)
                      Text(
                        '${asyncSnapshot.data?[index].title}',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          overflow: TextOverflow.fade,
                        ),
                        maxLines: 3,
                      ),
                  ],
                ),
              );
            },
            separatorBuilder: (context, index) => const SizedBox(width: 14),
          );
        },
      ),
    );
  }
}
