import '../repository/user_movies_repo.dart';

class ToggleWatchlistUseCase {
  final UserMoviesRepo repo;
  ToggleWatchlistUseCase(this.repo);

  Future<bool> call(int movieId) async {
    final saved = await repo.isInWatchlist(movieId);
    if (saved) {
      await repo.removeFromWatchlist(movieId);
      return false;
    }
    await repo.addToWatchlist(movieId);
    return true;
  }
}