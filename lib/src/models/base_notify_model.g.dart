// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base_notify_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BaseNotifyModel<T> _$BaseNotifyModelFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    BaseNotifyModel<T>()
      ..dateLabel = json['dateLabel'] as String?
      ..date = Utilities.fromJsonDate(json['date'] as String?)
      ..items =
          (json['items'] as List<dynamic>?)?.map(fromJsonT).toList() ?? [];

Map<String, dynamic> _$BaseNotifyModelToJson<T>(
  BaseNotifyModel<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  if (instance.dateLabel case final value?) 'dateLabel': value,
  if (Utilities.toJsonDate(instance.date) case final value?) 'date': value,
  'items': instance.items.map(toJsonT).toList(),
};
