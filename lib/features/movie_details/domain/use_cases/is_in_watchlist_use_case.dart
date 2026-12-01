import '../repository/user_movies_repo.dart';

class IsInWatchlistUseCase {
  final UserMoviesRepo repo;
  IsInWatchlistUseCase(this.repo);

  Future<bool> call(int movieId) {
    return repo.isInWatchlist(movieId);
  }
}