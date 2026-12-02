import 'package:dio/dio.dart';
import 'package:movies_app/core/constants/api_constants.dart';
import 'package:movies_app/features/main_navigation/data/model/Home_tab_model.dart';
import 'package:movies_app/features/main_navigation/data/model/Movies.dart';

class HomeTabDataSources {
  final Dio dio;
  HomeTabDataSources(this.dio);

  Future<List<Movies>> getMovies({
    String? genre,
    int limit = 10,
    String? sortBy,
    String? query,  
  int page = 1,
  }) async {
    try {
      final response = await dio.get(
        ApiConstants.listMovies,
        queryParameters: {
          'limit': limit,
          if (genre != null) 'genre': genre,
          if (sortBy != null) 'sort_by': sortBy,
          if (query != null) 'query_term': query, 
        },
      );

      final result = HomeTabModel.fromJson(response.data);
      return result.data?.movies ?? [];
    } on DioException {
      throw Exception('Something went wrong, check your internet and try again');
    }
  }




}

