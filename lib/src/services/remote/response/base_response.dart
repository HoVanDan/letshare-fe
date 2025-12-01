import 'package:json_annotation/json_annotation.dart';
import 'package:letshare/src/services/remote/code_error.dart';

part 'base_response.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class BaseResponse<T> {
  @JsonKey(name: 'status_code')
  int? statusCode;

  @JsonKey(name: 'success')
  bool? isSuccess;

  @JsonKey(name: 'data')
  T? data;

  @JsonKey(name: 'message')
  dynamic isMessage;

  @JsonKey(name: 'errors')
  dynamic errors;

  @JsonKey(includeFromJson: false)
  bool get success => isSuccess ?? false;

  @JsonKey(includeFromJson: false)
  String get message {
    if (isMessage is String) {
      return (isMessage as String).toLang ?? isMessage;
    } else if (isMessage is List) {
      final list = isMessage as List;
      if (list.isNotEmpty && list.first is String) {
        return (list.first as String).toLang ?? list.first;
      } else {
        return 'Unknown error';
      }
    } else {
      return 'Unknown error';
    }
  }

  /// COMMON ///
  @JsonKey(name: 'nextCursor')
  String? nextCursor;

  @JsonKey(name: 'score')
  int? score;

  @JsonKey(name: 'total')
  int? total;

  @JsonKey(name: 'correct')
  int? correct;

  @JsonKey(name: 'incorrect')
  int? incorrect;

  @JsonKey(name: 'currentLevel')
  int? currentLevel;

  @JsonKey(name: 'progressToNextLevel')
  int? progressToNextLevel;

  BaseResponse();

  factory BaseResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$BaseResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object Function(T value) toJsonT) =>
      _$BaseResponseToJson(this, toJsonT);
}
