import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/features/main_navigation/tabs/browse_tab/domain/use_cases/get_movies_by_genre_use_case.dart';
import 'package:movies_app/features/main_navigation/tabs/browse_tab/presentation/cubit/browse_state.dart';


@injectable
class BrowseCubit extends Cubit<BrowseState>{
  final GetMoviesByGenreUseCase getMoviesByGenreUseCase;

  BrowseCubit({
    required this.getMoviesByGenreUseCase,
}) : super(const BrowseState());

  Future<void> getMoviesByGenre(String genre)async{
    emit(state.copywith(
      status: BrowseStatus.loading ,
      clearErrorMessage: true,
    ));

    try{
      final movies = await getMoviesByGenreUseCase.call(genre);

      emit(state.copywith(
        status: BrowseStatus.success,
        movies: movies
      ));
    }catch(e){
      emit(state.copywith(
        status:  BrowseStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }
}