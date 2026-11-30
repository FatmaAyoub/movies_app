import 'package:injectable/injectable.dart';
import 'package:movies_app/features/main_navigation/tabs/browse_tab/data/data_source/remote/browse_remote_data_source.dart';
import 'package:movies_app/features/main_navigation/tabs/browse_tab/domain/entities/movie_entity.dart';
import 'package:movies_app/features/main_navigation/tabs/browse_tab/domain/repositories/browse_repository.dart';

@LazySingleton(as: BrowseRepository)
class BrowseRepositoryImpl implements BrowseRepository{
  final BrowseRemoteDataSource remoteDataSource;
  BrowseRepositoryImpl({
    required this.remoteDataSource
});

  @override
  Future<List<MovieEntity>> getMoviesByGenre(String genre) async{
    final movies = await remoteDataSource.getMoviesByGenre(genre);

    return movies.map((movie) => movie.toEntity()).toList();
  }

}