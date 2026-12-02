import 'package:movies_app/features/main_navigation/domain/entities/home_tab_entities.dart';

abstract class HomeTabRepo {
  Future<List<HomeTabEntities>> getMovies({
    String? genre,
    int limit,
    String? sortBy,
    String? query,
    int page = 1,
  });
}
