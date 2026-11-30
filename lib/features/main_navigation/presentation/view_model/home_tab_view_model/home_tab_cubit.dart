import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/use_cases/home_tab_use_case.dart';
import 'home_tab_states.dart';

class HomeCubit extends Cubit<HomeTabState> {
  final HomeTabUseCase getMoviesUseCase;
  final String genre;

  HomeCubit({
    required this.genre,
    required this.getMoviesUseCase,
  }) : super(Loading());

  Future<void> loadMovies() async {
    emit(Loading());
    try {
      final available = await getMoviesUseCase(limit: 20, sortBy: 'date_added');
      final byGenre = await getMoviesUseCase(genre: genre, limit: 20);

      emit(Success(
        availableMovies: available,
        genreMovies: byGenre,
        genre: genre,
      ));
    } catch (e) {
      emit(Error(e.toString().replaceFirst('Exception: ', '')));
    }
  }
}