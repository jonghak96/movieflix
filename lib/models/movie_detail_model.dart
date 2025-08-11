class MovieDetailModel {
  final bool adult;
  final String backdropPath;
  final dynamic belongsToCollection;
  final num budget;
  final List<Map<String, dynamic>> genres;
  final String homepage;
  final int id;
  final String imdbId;
  final List<String> originalCountries;
  final String originalLanguage;
  final String originalTitle;
  final String overview;
  final double popularity;
  final String posterPath;
  final List<Map<String, dynamic>> productionCompanies;
  final List<Map<String, dynamic>> productionCountries;
  final String releaseDate;
  final num revenue;
  final int runtime;
  final List<Map<String, dynamic>> spokenLanguages;
  final String status;
  final String tagline;
  final String title;
  final bool video;
  final double voteAverage;
  final int voteCount;

  MovieDetailModel({
    required this.adult,
    required this.backdropPath,
    required this.belongsToCollection,
    required this.budget,
    required this.genres,
    required this.homepage,
    required this.id,
    required this.imdbId,
    required this.originalCountries,
    required this.originalLanguage,
    required this.originalTitle,
    required this.overview,
    required this.popularity,
    required this.posterPath,
    required this.productionCompanies,
    required this.productionCountries,
    required this.releaseDate,
    required this.revenue,
    required this.runtime,
    required this.spokenLanguages,
    required this.status,
    required this.tagline,
    required this.title,
    required this.video,
    required this.voteAverage,
    required this.voteCount,
  });

  MovieDetailModel.fromJson(Map<String, dynamic> json)
    : adult = json['adult'],
      backdropPath = json['backdrop_path'],
      belongsToCollection = json['belongs_to_collection'],
      budget = json['budget'],
      genres = List<Map<String, dynamic>>.from(json['genres']),
      homepage = json['homepage'],
      id = json['id'],
      imdbId = json['imdb_id'],
      originalCountries = List<String>.from(json['origin_country']),
      originalLanguage = json['original_language'],
      originalTitle = json['original_title'],
      overview = json['overview'],
      popularity = (json['popularity'] as num).toDouble(),
      posterPath = json['poster_path'],
      productionCompanies = List<Map<String, dynamic>>.from(
        json['production_companies'],
      ),
      productionCountries = List<Map<String, dynamic>>.from(
        json['production_countries'],
      ),
      releaseDate = json['release_date'],
      revenue = json['revenue'],
      runtime = json['runtime'],
      spokenLanguages = List<Map<String, dynamic>>.from(
        json['spoken_languages'],
      ),
      status = json['status'],
      tagline = json['tagline'],
      title = json['title'],
      video = json['video'],
      voteAverage = (json['vote_average'] as num).toDouble(),
      voteCount = json['vote_count'];
}
