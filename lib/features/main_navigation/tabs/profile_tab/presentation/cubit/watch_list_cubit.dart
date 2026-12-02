import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/features/main_navigation/tabs/profile_tab/presentation/cubit/get_movies_list_count_use_case.dart';
import 'package:movies_app/features/main_navigation/tabs/profile_tab/presentation/cubit/watch_list_states.dart';

import '../../domain/use_case/get_history_movies_use_case.dart';
import '../../domain/use_case/get_watchlist_movies_use_case.dart';

class WatchListCubit extends Cubit<WatchListStates>{

  final GetWatchlistMoviesUseCase getWatchlistMoviesUseCase;
  final GetHistoryMoviesUseCase getHistoryMoviesUseCase;
  final GetMoviesListCountUseCase getMoviesListCountUseCase;

  WatchListCubit(this.getWatchlistMoviesUseCase,this.getHistoryMoviesUseCase,this.getMoviesListCountUseCase):  super(const WatchListStates());


  Future<void> getWatchlistMovies()async{
    emit(state.copywith(status: WatchListStatus.loading));


    try{
      final movies = await getWatchlistMoviesUseCase();
      final count = await getMoviesListCountUseCase();
      emit(state.copywith(
        status: WatchListStatus.success,
        movies: movies,
        watchlistCount: count.$1,// awel value
        historyCount: count.$2, // second value
      ));
    }catch(e){
      emit(state.copywith(
        status: WatchListStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }


  Future<void> getHistoryMovies() async {
    emit(state.copywith(status: WatchListStatus.loading));

    try {
      final movies = await getHistoryMoviesUseCase();
      final count = await getMoviesListCountUseCase();
      emit(state.copywith(
        status: WatchListStatus.success,
        movies: movies,
        watchlistCount: count.$1,
        historyCount: count.$2,
      ));
    } catch (e) {
      emit(state.copywith(
        status: WatchListStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }
}