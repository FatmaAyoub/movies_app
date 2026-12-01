import 'movie_details_model.dart';

class MovieDetailsData {
  MovieDetailsData.fromJson(dynamic json) {
    movie = json['movie'] != null
        ? MovieDetailsModel.fromJson(json['movie'])
        : null;
  }

  MovieDetailsModel? movie;
}