// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'language_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LanguageModel _$LanguageModelFromJson(Map<String, dynamic> json) =>
    LanguageModel()
      ..id = (json['id'] as num?)?.toInt()
      ..name = json['name'] as String?
      ..code = json['code'] as String? ?? 'fr'
      ..flag = json['flag'] as String?;

Map<String, dynamic> _$LanguageModelToJson(LanguageModel instance) =>
    <String, dynamic>{
      if (instance.id case final value?) 'id': value,
      if (instance.name case final value?) 'name': value,
      'code': instance.code,
      if (instance.flag case final value?) 'flag': value,
    };
