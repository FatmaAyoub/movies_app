part of 'search_tab_cubit.dart';

sealed class SearchTabState extends Equatable {
  const SearchTabState();

  @override
  List<Object?> get props => [];
}

class SearchTabInitial extends SearchTabState {
  const SearchTabInitial();
}

class SearchTabLoading extends SearchTabState {
  const SearchTabLoading();
}

class SearchTabEmpty extends SearchTabState {
  const SearchTabEmpty();
}

class SearchTabFailure extends SearchTabState {
  const SearchTabFailure(this.messageKey);
  final String messageKey;

  @override
  List<Object?> get props => [messageKey];
}

class SearchTabSuccess extends SearchTabState {
  const SearchTabSuccess({
    required this.movies,
    required this.query,
    required this.page,
    required this.hasMore,
    this.isLoadingMore = false,
    this.loadMoreFailed = false,
  });

  final List<HomeTabEntities> movies;
  final String query;
  final int page;
  final bool hasMore;
  final bool isLoadingMore;
  final bool loadMoreFailed;

  SearchTabSuccess copyWith({
    List<HomeTabEntities>? movies,
    int? page,
    bool? hasMore,
    bool? isLoadingMore,
    bool? loadMoreFailed,
  }) {
    return SearchTabSuccess(
      movies: movies ?? this.movies,
      query: query,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      loadMoreFailed: loadMoreFailed ?? this.loadMoreFailed,
    );
  }

  @override
  List<Object?> get props => [
    movies,
    query,
    page,
    hasMore,
    isLoadingMore,
    loadMoreFailed,
  ];
}
