// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppUserModel _$AppUserModelFromJson(Map<String, dynamic> json) =>
    AppUserModel()
      ..id = json['id'] as String?
      ..email = json['email'] as String?
      ..role = json['role'] as String?
      ..isEmailVerified = json['isEmailVerified'] as bool?
      ..productId = json['productId'] as String?
      ..profile =
          json['profile'] == null
              ? null
              : ProfileModel.fromJson(json['profile'] as Map<String, dynamic>);

Map<String, dynamic> _$AppUserModelToJson(AppUserModel instance) =>
    <String, dynamic>{
      if (instance.id case final value?) 'id': value,
      if (instance.email case final value?) 'email': value,
      if (instance.role case final value?) 'role': value,
      if (instance.isEmailVerified case final value?) 'isEmailVerified': value,
      if (instance.productId case final value?) 'productId': value,
      if (instance.profile?.toJson() case final value?) 'profile': value,
    };
