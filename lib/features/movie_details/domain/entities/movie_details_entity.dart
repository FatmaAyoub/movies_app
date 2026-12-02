import 'cast_entity.dart';

class MovieDetailsEntity {
  final int id;
  final String title;
  final int year;
  final double rating;
  final int runtime;
  final int likeCount;
  final String description;
  final List<String> genres;
  final String ytTrailerCode;
  final String posterImage;
  final List<String> screenshots;
  final List<CastEntity> cast;

  const MovieDetailsEntity({
    required this.id,
    required this.title,
    required this.year,
    required this.rating,
    required this.runtime,
    required this.likeCount,
    required this.description,
    required this.genres,
    required this.ytTrailerCode,
    required this.posterImage,
    required this.screenshots,
    required this.cast,
  });
}
