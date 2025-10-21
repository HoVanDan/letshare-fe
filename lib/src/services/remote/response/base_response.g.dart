// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BaseResponse<T> _$BaseResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    BaseResponse<T>()
      ..statusCode = (json['status_code'] as num?)?.toInt()
      ..isSuccess = json['success'] as bool?
      ..data = _$nullableGenericFromJson(json['data'], fromJsonT)
      ..isMessage = json['message']
      ..errors = json['errors']
      ..nextCursor = json['nextCursor'] as String?
      ..score = (json['score'] as num?)?.toInt()
      ..total = (json['total'] as num?)?.toInt()
      ..correct = (json['correct'] as num?)?.toInt()
      ..incorrect = (json['incorrect'] as num?)?.toInt()
      ..currentLevel = (json['currentLevel'] as num?)?.toInt()
      ..progressToNextLevel = (json['progressToNextLevel'] as num?)?.toInt();

Map<String, dynamic> _$BaseResponseToJson<T>(
  BaseResponse<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'status_code': instance.statusCode,
  'success': instance.isSuccess,
  'data': _$nullableGenericToJson(instance.data, toJsonT),
  'message': instance.isMessage,
  'errors': instance.errors,
  'nextCursor': instance.nextCursor,
  'score': instance.score,
  'total': instance.total,
  'correct': instance.correct,
  'incorrect': instance.incorrect,
  'currentLevel': instance.currentLevel,
  'progressToNextLevel': instance.progressToNextLevel,
};

T? _$nullableGenericFromJson<T>(
  Object? input,
  T Function(Object? json) fromJson,
) => input == null ? null : fromJson(input);

Object? _$nullableGenericToJson<T>(
  T? input,
  Object? Function(T value) toJson,
) => input == null ? null : toJson(input);
