import 'package:equatable/equatable.dart';

class HomeTabEntities  {
  final int id;
  final String title;
  final double rating;
  final String mediumCoverImage;
  final String backgroundImage;

  const HomeTabEntities({
    required this.id,
    required this.title,
    required this.rating,
    required this.mediumCoverImage,
    required this.backgroundImage,
  });


}