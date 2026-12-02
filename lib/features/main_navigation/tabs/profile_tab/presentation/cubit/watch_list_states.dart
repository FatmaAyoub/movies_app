import 'package:equatable/equatable.dart';

import '../../../browse_tab/domain/entities/movie_entity.dart';

enum WatchListStatus { initial, loading, success, failure }

class WatchListStates extends Equatable {
  final WatchListStatus status;
  final List<MovieEntity> movies;
  final String? errorMessage;
  final int watchlistCount;
  final int historyCount;


  const WatchListStates({
    this.status = WatchListStatus.initial,
    this.movies = const [],
    this.errorMessage,
    this.watchlistCount = 0,
    this.historyCount = 0,
  });

  WatchListStates copywith({
    WatchListStatus? status,
    List<MovieEntity>? movies,
    String? errorMessage,
    int? watchlistCount,
    int? historyCount,
  }) {
    return WatchListStates(
      status: status ?? this.status,
      movies: movies ?? this.movies,
      errorMessage: errorMessage,
      watchlistCount: watchlistCount ?? this.watchlistCount,
      historyCount: historyCount ?? this.historyCount,
    );
  }

  @override
  List<Object?> get props => [
    status,
    movies,
    errorMessage,
    watchlistCount,
    historyCount,
  ];
}