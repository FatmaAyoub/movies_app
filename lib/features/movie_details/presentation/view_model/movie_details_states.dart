import 'package:movies_app/features/main_navigation/domain/entities/home_tab_entities.dart';
import '../../domain/entities/movie_details_entity.dart';

sealed class MovieDetailsState {}

class MovieDetailsLoading extends MovieDetailsState {}

class MovieDetailsSuccess extends MovieDetailsState {
  final MovieDetailsEntity movie;
  final List<HomeTabEntities> similar;
  final bool isSaved;

  MovieDetailsSuccess({
    required this.movie,
    required this.similar,
    required this.isSaved,
  });
}

class MovieDetailsError extends MovieDetailsState {
  final String message;

  MovieDetailsError(this.message);
}