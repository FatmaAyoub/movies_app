import 'package:movies_app/features/main_navigation/tabs/browse_tab/domain/entities/movie_entity.dart';
import 'package:movies_app/features/movie_details/domain/entities/movie_details_entity.dart';
import 'package:movies_app/features/movie_details/domain/repository/movie_details_repo.dart';
import 'package:movies_app/features/movie_details/domain/repository/user_movies_repo.dart';

class GetWatchlistMoviesUseCase {
  final UserMoviesRepo userMoviesRepo;
  final MovieDetailsRepo movieDetailsRepo;

  GetWatchlistMoviesUseCase(this.userMoviesRepo,this.movieDetailsRepo,);

  Future<List<MovieEntity>> call()async{
    final ids = await userMoviesRepo.getWatchlistIds();
    final movies = <MovieDetailsEntity>[];

    for(final id in ids){
      final movie = await movieDetailsRepo.getMovieDetails(id);
      movies.add(movie);
    }

    return movies.map((movie) {
      return MovieEntity(
          movieUrl: movie.posterImage,
          rating: movie.rating,
          id: movie.id
      );
    },).toList();
}
}