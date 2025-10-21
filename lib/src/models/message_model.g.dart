// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessageModel _$MessageModelFromJson(Map<String, dynamic> json) =>
    MessageModel()
      ..roomId = json['roomId'] as String?
      ..id = json['id'] as String?
      ..content = json['content'] as String?
      ..files =
          (json['files'] as List<dynamic>?)
              ?.map((e) => MediaModel.fromJson(e as Map<String, dynamic>))
              .toList()
      ..user =
          json['user'] == null
              ? null
              : AppUserModel.fromJson(json['user'] as Map<String, dynamic>)
      ..status = json['status'] as bool?
      ..createdDate = Utilities.fromJsonDate(json['createdDate'] as String?);

Map<String, dynamic> _$MessageModelToJson(MessageModel instance) =>
    <String, dynamic>{
      if (instance.roomId case final value?) 'roomId': value,
      if (instance.id case final value?) 'id': value,
      if (instance.content case final value?) 'content': value,
      if (instance.files?.map((e) => e.toJson()).toList() case final value?)
        'files': value,
      if (instance.user?.toJson() case final value?) 'user': value,
      if (instance.status case final value?) 'status': value,
      if (Utilities.toJsonDate(instance.createdDate) case final value?)
        'createdDate': value,
    };
