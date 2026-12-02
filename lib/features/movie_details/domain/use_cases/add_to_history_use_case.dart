import '../repository/user_movies_repo.dart';

class AddToHistoryUseCase {
  final UserMoviesRepo repo;
  AddToHistoryUseCase(this.repo);

  Future<void> call(int movieId) {
    return repo.addToHistory(movieId);
  }
}