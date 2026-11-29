import 'package:movies_app/features/main_navigation/tabs/browse_tab/domain/entities/movie_entity.dart';

abstract class BrowseRepository {
  Future <List<MovieEntity>> getMoviesByGenre(String genre);
}