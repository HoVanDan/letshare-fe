// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthResponse _$AuthResponseFromJson(Map<String, dynamic> json) =>
    AuthResponse()
      ..accessToken = json['accessToken'] as String?
      ..refreshToken = json['refreshToken'] as String?
      ..user =
          json['user'] == null
              ? null
              : AppUserModel.fromJson(json['user'] as Map<String, dynamic>);

Map<String, dynamic> _$AuthResponseToJson(AuthResponse instance) =>
    <String, dynamic>{
      if (instance.accessToken case final value?) 'accessToken': value,
      if (instance.refreshToken case final value?) 'refreshToken': value,
      if (instance.user?.toJson() case final value?) 'user': value,
    };
