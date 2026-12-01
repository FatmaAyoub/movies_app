
import 'package:movies_app/features/main_navigation/domain/entities/home_tab_entities.dart';
import 'package:movies_app/features/main_navigation/domain/repository/home_tab_repo.dart';


class SearchMoviesUseCase {
  const SearchMoviesUseCase(this._repo);

  final HomeTabRepo _repo;

  Future<List<HomeTabEntities>> call({
    required String query,
    required int page,
    required int limit,
  }) =>
      _repo.getMovies(query: query, page: page, limit: limit);
}