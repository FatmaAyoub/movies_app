import '../../domain/entities/cast_entity.dart';

class CastModel {
  CastModel({
    this.name,
    this.characterName,
    this.urlSmallImage,
    this.imdbCode,
  });

  CastModel.fromJson(dynamic json) {
    name = json['name'];
    characterName = json['character_name'];
    urlSmallImage = json['url_small_image'];
    imdbCode = json['imdb_code'];
  }

  String? name;
  String? characterName;
  String? urlSmallImage;
  String? imdbCode;

  CastEntity toEntity() {
    return CastEntity(
      name: name ?? '',
      characterName: characterName ?? '',
      imageUrl: urlSmallImage ?? '',
    );
  }
}