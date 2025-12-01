// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'typing_indicator_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TypingIndicatorModel _$TypingIndicatorModelFromJson(
  Map<String, dynamic> json,
) => TypingIndicatorModel(
  groupId: json['groupId'] as String?,
  userId: json['userId'] as String?,
  userName: json['userName'] as String?,
  userAvatar: json['userAvatar'] as String?,
  isTyping: json['isTyping'] as bool? ?? false,
);

Map<String, dynamic> _$TypingIndicatorModelToJson(
  TypingIndicatorModel instance,
) => <String, dynamic>{
  if (instance.groupId case final value?) 'groupId': value,
  if (instance.userId case final value?) 'userId': value,
  if (instance.userName case final value?) 'userName': value,
  if (instance.userAvatar case final value?) 'userAvatar': value,
  if (instance.isTyping case final value?) 'isTyping': value,
};
