import 'package:movies_app/features/main_navigation/data/data_sources/home_tab_data_sources.dart';
import 'package:movies_app/features/main_navigation/domain/entities/home_tab_entities.dart';
import 'package:movies_app/features/main_navigation/domain/repository/home_tab_repo.dart';

class HomeTabRepoImpl implements HomeTabRepo {
  final HomeTabDataSources homeDataSource;
  HomeTabRepoImpl(this.homeDataSource);

  @override
  Future<List<HomeTabEntities>> getMovies({
    String? genre,
    int limit = 10,
    String? sortBy,
    String? query,
    int page = 1,
  }) async {
    final movies = await homeDataSource.getMovies(
      genre: genre,
      limit: limit,
      sortBy: sortBy,
    );

    return movies.map((movie) => movie.toEntity()).toList();
  }
}
