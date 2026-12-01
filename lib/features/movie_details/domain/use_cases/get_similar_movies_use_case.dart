import 'package:movies_app/features/main_navigation/domain/entities/home_tab_entities.dart';
import '../repository/movie_details_repo.dart';

class GetSimilarMoviesUseCase {
  final MovieDetailsRepo repo;
  GetSimilarMoviesUseCase(this.repo);

  Future<List<HomeTabEntities>> call(int movieId) {
    return repo.getSimilarMovies(movieId);
  }
}