// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MediaModel _$MediaModelFromJson(Map<String, dynamic> json) =>
    MediaModel()
      ..id = (json['id'] as num?)?.toInt()
      ..url = json['url'] as String?
      ..imageUrl = json['imageUrl'] as String?
      ..type = json['type'] as String?;

Map<String, dynamic> _$MediaModelToJson(MediaModel instance) =>
    <String, dynamic>{
      if (instance.id case final value?) 'id': value,
      if (instance.url case final value?) 'url': value,
      if (instance.imageUrl case final value?) 'imageUrl': value,
      if (instance.type case final value?) 'type': value,
    };
