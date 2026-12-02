import 'package:movies_app/features/main_navigation/domain/entities/home_tab_entities.dart';
import '../entities/movie_details_entity.dart';

abstract class MovieDetailsRepo {
  Future<MovieDetailsEntity> getMovieDetails(int movieId);

  Future<List<HomeTabEntities>> getSimilarMovies(int movieId);
}