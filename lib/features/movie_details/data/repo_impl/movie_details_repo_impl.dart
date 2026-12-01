import 'package:movies_app/features/main_navigation/domain/entities/home_tab_entities.dart';
import '../../domain/entities/movie_details_entity.dart';
import '../../domain/repository/movie_details_repo.dart';
import '../data_sources/movie_details_data_source.dart';

class MovieDetailsRepoImpl implements MovieDetailsRepo {
  final MovieDetailsDataSource dataSource;
  MovieDetailsRepoImpl(this.dataSource);

  @override
  Future<MovieDetailsEntity> getMovieDetails(int movieId) async {
    final movie = await dataSource.getMovieDetails(movieId);
    return movie.toEntity();
  }

  @override
  Future<List<HomeTabEntities>> getSimilarMovies(int movieId) async {
    final movies = await dataSource.getSimilarMovies(movieId);
    return movies.map((m) => m.toEntity()).toList();
  }
}