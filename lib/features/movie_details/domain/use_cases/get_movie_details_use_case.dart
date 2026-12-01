import '../entities/movie_details_entity.dart';
import '../repository/movie_details_repo.dart';

class GetMovieDetailsUseCase {
  final MovieDetailsRepo repo;
  GetMovieDetailsUseCase(this.repo);

  Future<MovieDetailsEntity> call(int movieId) {
    return repo.getMovieDetails(movieId);
  }
}