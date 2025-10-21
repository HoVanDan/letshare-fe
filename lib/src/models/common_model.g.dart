// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'common_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CommonModel _$CommonModelFromJson(Map<String, dynamic> json) =>
    CommonModel()
      ..id = (json['id'] as num?)?.toInt()
      ..name = json['name'] as String?
      ..title = json['title'] as String?
      ..description = json['description'] as String?
      ..url = json['url'] as String?
      ..value = json['value'] as String?;

Map<String, dynamic> _$CommonModelToJson(CommonModel instance) =>
    <String, dynamic>{
      if (instance.id case final value?) 'id': value,
      if (instance.name case final value?) 'name': value,
      if (instance.title case final value?) 'title': value,
      if (instance.description case final value?) 'description': value,
      if (instance.url case final value?) 'url': value,
      if (instance.value case final value?) 'value': value,
    };
