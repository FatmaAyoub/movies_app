import '../../../../../movie_details/domain/repository/movie_details_repo.dart';
import '../../../../../movie_details/domain/repository/user_movies_repo.dart';
import '../../../browse_tab/domain/entities/movie_entity.dart';

class GetHistoryMoviesUseCase {
  final UserMoviesRepo userMoviesRepo;
  final MovieDetailsRepo movieDetailsRepo;

  GetHistoryMoviesUseCase(
      this.userMoviesRepo,
      this.movieDetailsRepo,
      );

  Future<List<MovieEntity>> call() async {
    final ids = await userMoviesRepo.getHistoryIds();

    final movies = <MovieEntity>[];

    for (final id in ids) {
      final movie = await movieDetailsRepo.getMovieDetails(id);
      movies.add(
        MovieEntity(
          id: movie.id,
          movieUrl: movie.posterImage,
          rating: movie.rating,
        ),
      );
    }

    return movies;
  }
}