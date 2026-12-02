import 'package:movies_app/features/main_navigation/domain/entities/home_tab_entities.dart';

sealed class HomeTabState {}

class Loading extends HomeTabState {}

class Success extends HomeTabState {
  final List<HomeTabEntities> availableMovies;
  final List<HomeTabEntities> genreMovies;
  final String genre;

  Success({
    required this.availableMovies,
    required this.genreMovies,
    required this.genre,
  });
}

class Error extends HomeTabState {
  final String message;

  Error(this.message);
}