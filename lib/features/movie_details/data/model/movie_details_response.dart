
import 'movie_details_data.dart';

class MovieDetailsResponse {
  MovieDetailsResponse.fromJson(dynamic json) {
    status = json['status'];
    statusMessage = json['status_message'];
    data = json['data'] != null ? MovieDetailsData.fromJson(json['data']) : null;
  }

  String? status;
  String? statusMessage;
  MovieDetailsData? data;
}