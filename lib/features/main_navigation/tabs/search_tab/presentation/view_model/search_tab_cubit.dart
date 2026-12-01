
import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/features/main_navigation/domain/entities/home_tab_entities.dart';
import 'package:movies_app/features/main_navigation/tabs/search_tab/domain/use_cases/search_movies_use_case.dart';

part 'search_tab_states.dart';

class SearchTabCubit extends Cubit<SearchTabState> {
  SearchTabCubit(this._searchMoviesUseCase) : super(const SearchTabInitial());

  final SearchMoviesUseCase _searchMoviesUseCase;

  static const int _pageSize = 20;
  static const Duration _debounceDuration = Duration(milliseconds: 500);

  Timer? _debounce;

 
  String _query = '';


  void onQueryChanged(String value) {
    _debounce?.cancel();
    final query = value.trim();

    if (query.isEmpty) {
      _query = '';
      emit(const SearchTabInitial());
      return;
    }

    _debounce = Timer(_debounceDuration, () => _search(query));
  }

  Future<void> _search(String query) async {
    _query = query;
    emit(const SearchTabLoading());

    try {
      final movies = await _searchMoviesUseCase(
        query: query,
        page: 1,
        limit: _pageSize,
      );

    
      if (isClosed || query != _query) return;

      emit(
        movies.isEmpty
            ? const SearchTabEmpty()
            : SearchTabSuccess(
                movies: movies,
                query: query,
                page: 1,
            
                hasMore: movies.length >= _pageSize,
              ),
      );
    } catch (e, st) {
      debugPrint('SEARCH ERROR: $e\n$st');
      if (isClosed || query != _query) return;
      emit(const SearchTabFailure('errorUnknown'));
    }
  }


  Future<void> loadMore({bool force = false}) async {
    final current = state;
    if (current is! SearchTabSuccess) return;
    if (!current.hasMore || current.isLoadingMore) return;

    if (current.loadMoreFailed && !force) return;

    emit(current.copyWith(isLoadingMore: true, loadMoreFailed: false));

    try {
      final next = await _searchMoviesUseCase(
        query: current.query,
        page: current.page + 1,
        limit: _pageSize,
      );

      if (isClosed || current.query != _query) return;

      emit(
        current.copyWith(
          movies: [...current.movies, ...next],
          page: current.page + 1,
          hasMore: next.length >= _pageSize,
          isLoadingMore: false,
        ),
      );
    } catch (e, st) {
      debugPrint('SEARCH LOAD MORE ERROR: $e\n$st');
      if (isClosed || current.query != _query) return;
      emit(current.copyWith(isLoadingMore: false, loadMoreFailed: true));
    }
  }

 
  Future<void> retry() async {
    if (_query.isEmpty) return;
    await _search(_query);
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}