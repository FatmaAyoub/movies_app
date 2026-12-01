import '../../domain/entities/movie_details_entity.dart';
import 'cast_model.dart';

class MovieDetailsModel {
  MovieDetailsModel.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    year = json['year'];
    rating = json['rating'];
    runtime = json['runtime'];
    likeCount = json['like_count'];
    descriptionFull = json['description_full'];
    descriptionIntro = json['description_intro'];
    genres = json['genres'] != null ? json['genres'].cast<String>() : [];
    ytTrailerCode = json['yt_trailer_code'];
    backgroundImage = json['background_image'];
    largeCoverImage = json['large_cover_image'];
    mediumScreenshotImage1 = json['medium_screenshot_image1'];
    mediumScreenshotImage2 = json['medium_screenshot_image2'];
    mediumScreenshotImage3 = json['medium_screenshot_image3'];
    if (json['cast'] != null) {
      cast = [];
      json['cast'].forEach((v) {
        cast?.add(CastModel.fromJson(v));
      });
    }
  }

  num? id;
  String? title;
  num? year;
  num? rating;
  num? runtime;
  num? likeCount;
  String? descriptionFull;
  String? descriptionIntro;
  List<String>? genres;
  String? ytTrailerCode;
  String? backgroundImage;
  String? largeCoverImage;
  String? mediumScreenshotImage1;
  String? mediumScreenshotImage2;
  String? mediumScreenshotImage3;
  List<CastModel>? cast;

  MovieDetailsEntity toEntity() {
    final description = (descriptionFull?.isNotEmpty ?? false)
        ? descriptionFull!
        : (descriptionIntro ?? '');

    final screenshots = <String?>[
      mediumScreenshotImage1,
      mediumScreenshotImage2,
      mediumScreenshotImage3,
    ].whereType<String>().where((e) => e.isNotEmpty).toList();

    return MovieDetailsEntity(
      id: id?.toInt() ?? 0,
      title: title ?? '',
      year: year?.toInt() ?? 0,
      rating: rating?.toDouble() ?? 0,
      runtime: runtime?.toInt() ?? 0,
      likeCount: likeCount?.toInt() ?? 0,
      description: description,
      genres: genres ?? [],
      ytTrailerCode: ytTrailerCode ?? '',
      posterImage: (largeCoverImage?.isNotEmpty ?? false)
          ? largeCoverImage!
          : (backgroundImage ?? ''),
      screenshots: screenshots,
      cast: cast?.map((c) => c.toEntity()).toList() ?? [],
    );
  }
}