// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notify_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotifyModel _$NotifyModelFromJson(Map<String, dynamic> json) =>
    NotifyModel()
      ..id = json['id'] as String?
      ..title = json['title'] as String?
      ..body = json['body'] as String?
      ..readAt = Utilities.fromJsonDate(json['readAt'] as String?)
      ..createdAt = Utilities.fromJsonDate(json['createdAt'] as String?);

Map<String, dynamic> _$NotifyModelToJson(
  NotifyModel instance,
) => <String, dynamic>{
  if (instance.id case final value?) 'id': value,
  if (instance.title case final value?) 'title': value,
  if (instance.body case final value?) 'body': value,
  if (Utilities.toJsonDate(instance.readAt) case final value?) 'readAt': value,
  if (Utilities.toJsonDate(instance.createdAt) case final value?)
    'createdAt': value,
};
