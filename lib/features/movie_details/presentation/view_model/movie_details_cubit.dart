import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/features/main_navigation/domain/entities/home_tab_entities.dart';
import '../../domain/use_cases/add_to_history_use_case.dart';
import '../../domain/use_cases/get_movie_details_use_case.dart';
import '../../domain/use_cases/get_similar_movies_use_case.dart';
import '../../domain/use_cases/is_in_watchlist_use_case.dart';
import '../../domain/use_cases/toggle_watchlist_use_case.dart';
import 'movie_details_states.dart';

class MovieDetailsCubit extends Cubit<MovieDetailsState> {
  final int movieId;
  final GetMovieDetailsUseCase getDetailsUseCase;
  final GetSimilarMoviesUseCase getSimilarUseCase;
  final AddToHistoryUseCase addToHistoryUseCase;
  final IsInWatchlistUseCase isInWatchlistUseCase;
  final ToggleWatchlistUseCase toggleWatchlistUseCase;

  MovieDetailsCubit({
    required this.movieId,
    required this.getDetailsUseCase,
    required this.getSimilarUseCase,
    required this.addToHistoryUseCase,
    required this.isInWatchlistUseCase,
    required this.toggleWatchlistUseCase,
  }) : super(MovieDetailsLoading());

  Future<void> load() async {
    emit(MovieDetailsLoading());
    try {
      final (movie, similar, saved) = await (
      getDetailsUseCase(movieId),
      getSimilarUseCase(movieId).catchError((_) => <HomeTabEntities>[]),
      isInWatchlistUseCase(movieId).catchError((_) => false),
      ).wait;

      emit(MovieDetailsSuccess(movie: movie, similar: similar, isSaved: saved));
    } catch (e) {
      emit(MovieDetailsError(e.toString().replaceFirst('Exception: ', '')));
    }
  }
  Future<String?> toggleWatchlist() async {
    final current = state;
    if (current is! MovieDetailsSuccess) return null;
    try {
      final saved = await toggleWatchlistUseCase(movieId);
      emit(MovieDetailsSuccess(
        movie: current.movie,
        similar: current.similar,
        isSaved: saved,
      ));
      return null;
    } catch (e) {
      return e.toString().replaceFirst('Exception: ', '');
    }
  }

  Future<String?> addToHistory() async {
    try {
      await addToHistoryUseCase(movieId);
      return null;
    } catch (e) {
      return e.toString().replaceFirst('Exception: ', '');
    }
  }
}