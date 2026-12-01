import 'package:equatable/equatable.dart';
import 'package:movies_app/features/main_navigation/tabs/browse_tab/domain/entities/movie_entity.dart';




enum BrowseStatus {initial , loading , success , failure}

class  BrowseState extends Equatable{
  final BrowseStatus status;
  final List<MovieEntity> movies;
  final String? errorMessage;

  const BrowseState({
    this.status = BrowseStatus.initial,
    this.movies= const [],
    this.errorMessage,
});


  BrowseState copywith({
    BrowseStatus ? status ,
    List<MovieEntity>? movies,
    String? errorMessage ,
    bool clearErrorMessage = false,
}) {
    return BrowseState(
      status:  status ?? this.status,
      movies: movies ?? this.movies ,
      errorMessage: clearErrorMessage ? null : errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    movies,
    errorMessage
  ];

}