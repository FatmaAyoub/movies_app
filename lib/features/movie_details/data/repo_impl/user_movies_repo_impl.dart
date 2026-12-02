import '../../domain/repository/user_movies_repo.dart';
import '../data_sources/user_movies_data_source.dart';

class UserMoviesRepoImpl implements UserMoviesRepo {
  final UserMoviesDataSource dataSource;
  UserMoviesRepoImpl(this.dataSource);

  @override
  Future<void> addToHistory(int movieId) => dataSource.addToHistory(movieId);

  @override
  Future<List<int>> getHistoryIds() => dataSource.getHistoryIds();

  @override
  Future<bool> isInWatchlist(int movieId) => dataSource.isInWatchlist(movieId);

  @override
  Future<void> addToWatchlist(int movieId) => dataSource.addToWatchlist(movieId);

  @override
  Future<void> removeFromWatchlist(int movieId) =>
      dataSource.removeFromWatchlist(movieId);

  @override
  Future<List<int>> getWatchlistIds() => dataSource.getWatchlistIds();
}