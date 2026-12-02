abstract class UserMoviesRepo {
  
  Future<void> addToHistory(int movieId);
  Future<List<int>> getHistoryIds();


  Future<bool> isInWatchlist(int movieId);
  Future<void> addToWatchlist(int movieId);
  Future<void> removeFromWatchlist(int movieId);
  Future<List<int>> getWatchlistIds();
}