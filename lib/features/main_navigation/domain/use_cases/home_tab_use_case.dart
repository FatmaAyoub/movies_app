import 'package:movies_app/features/main_navigation/domain/entities/home_tab_entities.dart';
import '../repository/home_tab_repo.dart';

class HomeTabUseCase {
  final HomeTabRepo homeRepo;
  HomeTabUseCase(this.homeRepo);

  Future<List<HomeTabEntities>> call({
    String? genre,
    int limit = 10,
    String? sortBy,
    String? query,
    int page = 1,
  }) {
    return homeRepo.getMovies(
      genre: genre,
      limit: limit,
      sortBy: sortBy,
      query: query,
      page: page,
    );
  }
}