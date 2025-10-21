// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CommentModel _$CommentModelFromJson(Map<String, dynamic> json) =>
    CommentModel()
      ..id = json['id'] as String?
      ..content = json['content'] as String?
      ..user =
          json['userProfile'] == null
              ? null
              : AppUserModel.fromJson(
                json['userProfile'] as Map<String, dynamic>,
              )
      ..createdAt = Utilities.fromJsonDate(json['createdAt'] as String?);

Map<String, dynamic> _$CommentModelToJson(CommentModel instance) =>
    <String, dynamic>{
      if (instance.id case final value?) 'id': value,
      if (instance.content case final value?) 'content': value,
      if (instance.user?.toJson() case final value?) 'userProfile': value,
      if (Utilities.toJsonDate(instance.createdAt) case final value?)
        'createdAt': value,
    };
