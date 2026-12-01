import '../../../../../movie_details/domain/repository/user_movies_repo.dart';

class GetMoviesListCountUseCase {
  final UserMoviesRepo userMoviesRepo;

  GetMoviesListCountUseCase(this.userMoviesRepo);

  Future<(int, int)> call() async {
    final watchlistIds = await userMoviesRepo.getWatchlistIds();
    final historyIds = await userMoviesRepo.getHistoryIds();

    return (watchlistIds.length, historyIds.length);
  }

}