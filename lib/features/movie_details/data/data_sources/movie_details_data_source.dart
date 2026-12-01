import 'package:dio/dio.dart';
import 'package:movies_app/core/constants/api_constants.dart';
import 'package:movies_app/features/main_navigation/data/model/Home_tab_model.dart';
import 'package:movies_app/features/main_navigation/data/model/Movies.dart';
import '../model/movie_details_model.dart';
import '../model/movie_details_response.dart';

class MovieDetailsDataSource {
  final Dio dio;
  MovieDetailsDataSource(this.dio);

  Future<MovieDetailsModel> getMovieDetails(int movieId) async {
    try {
      final response = await dio.get(
        ApiConstants.movieDetails,
        queryParameters: {
          'movie_id': movieId,
          'with_images': true,
          'with_cast': true,
        },
      );

      final movie = MovieDetailsResponse.fromJson(response.data).data?.movie;

      if (movie == null || movie.id == null || movie.id == 0) {
        throw Exception('Movie not found');
      }
      return movie;
    } on DioException {
      throw Exception('Something went wrong, check your internet and try again');
    }
  }
  
  Future<List<Movies>> getSimilarMovies(int movieId) async {
    try {
      final response = await dio.get(
        ApiConstants.movieSuggestions,
        queryParameters: {'movie_id': movieId},
      );
      return HomeTabModel.fromJson(response.data).data?.movies ?? [];
    } on DioException {
      throw Exception('Something went wrong, check your internet and try again');
    }
  }
}