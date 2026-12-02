import 'package:injectable/injectable.dart';
import 'package:movies_app/features/main_navigation/tabs/browse_tab/domain/entities/movie_entity.dart';


import 'package:movies_app/features/main_navigation/tabs/browse_tab/domain/repositories/browse_repository.dart';


@lazySingleton
class GetMoviesByGenreUseCase {
  final BrowseRepository repository;

  GetMoviesByGenreUseCase({required this.repository});

  Future<List<MovieEntity>> call(String genre){
    return repository.getMoviesByGenre(genre);
  }
}