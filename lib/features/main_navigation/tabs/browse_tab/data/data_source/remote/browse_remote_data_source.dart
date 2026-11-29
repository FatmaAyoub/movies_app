import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/features/main_navigation/tabs/browse_tab/data/model/movie_model.dart';

@lazySingleton
class BrowseRemoteDataSource {
  final Dio dio;

  BrowseRemoteDataSource({required this.dio});

  Future<List<MovieModel>> getMoviesByGenre(String genre) async {
    final response = await dio.get(
      'https://movies-api.accel.li/api/v2/list_movies.json',
      queryParameters: {
        'genre' : genre,
        'limit' : 30,
      },
    );

    final data = response.data['data'];
    final dataList = data['movies'] as List;
    return dataList.map((movie) => MovieModel.fromJson(movie)).toList();
  }


}