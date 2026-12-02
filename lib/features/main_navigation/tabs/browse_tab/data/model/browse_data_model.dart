
import 'movie_model.dart';

class BrowseDataModel {
  BrowseDataModel({
    this.movieCount,
    this.limit,
    this.pageNumber,
    this.movies,
  });

  BrowseDataModel.fromJson(Map<String, dynamic> json) {
    movieCount = json['movie_count'];
    limit = json['limit'];
    pageNumber = json['page_number'];

    if (json['movies'] != null) {
      movies = (json['movies'] as List)
          .map((movie) => MovieModel.fromJson(movie))
          .toList();
    }
  }

  num? movieCount;
  num? limit;
  num? pageNumber;
  List<MovieModel>? movies;

  Map<String, dynamic> toJson() {
    return {
      'movie_count': movieCount,
      'limit': limit,
      'page_number': pageNumber,
      'movies': movies?.map((movie) => movie.toJson()).toList(),
    };
  }
}
