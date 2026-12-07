// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Character _$CharacterFromJson(Map<String, dynamic> json) => _Character(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  status: json['status'] as String,
  species: json['species'] as String,
  gender: json['gender'] as String,
  image: json['image'] as String,
  type: json['type'] as String,
  origin: Place.fromJson(json['origin'] as Map<String, dynamic>),
  location: Place.fromJson(json['location'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CharacterToJson(_Character instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'status': instance.status,
      'species': instance.species,
      'gender': instance.gender,
      'image': instance.image,
      'type': instance.type,
      'origin': instance.origin.toJson(),
      'location': instance.location.toJson(),
    };

_Place _$PlaceFromJson(Map<String, dynamic> json) =>
    _Place(name: json['name'] as String, url: json['url'] as String);

Map<String, dynamic> _$PlaceToJson(_Place instance) => <String, dynamic>{
  'name': instance.name,
  'url': instance.url,
};

_Info _$InfoFromJson(Map<String, dynamic> json) => _Info(
  count: (json['count'] as num).toInt(),
  pages: (json['pages'] as num).toInt(),
  next: json['next'] as String?,
  prev: json['prev'] as String?,
);

Map<String, dynamic> _$InfoToJson(_Info instance) => <String, dynamic>{
  'count': instance.count,
  'pages': instance.pages,
  'next': instance.next,
  'prev': instance.prev,
};

_Results _$ResultsFromJson(Map<String, dynamic> json) => _Results(
  info: Info.fromJson(json['info'] as Map<String, dynamic>),
  results: (json['results'] as List<dynamic>)
      .map((e) => Character.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ResultsToJson(_Results instance) => <String, dynamic>{
  'info': instance.info.toJson(),
  'results': instance.results.map((e) => e.toJson()).toList(),
};
