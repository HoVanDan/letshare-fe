// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthBody _$AuthBodyFromJson(Map<String, dynamic> json) =>
    AuthBody()
      ..email = json['email'] as String?
      ..otp = json['otp'] as String?
      ..password = json['password'] as String?
      ..profile =
          json['profile'] == null
              ? null
              : ProfileBody.fromJson(json['profile'] as Map<String, dynamic>);

Map<String, dynamic> _$AuthBodyToJson(AuthBody instance) => <String, dynamic>{
  if (instance.email case final value?) 'email': value,
  if (instance.otp case final value?) 'otp': value,
  if (instance.password case final value?) 'password': value,
  if (instance.profile?.toJson() case final value?) 'profile': value,
};

ProfileBody _$ProfileBodyFromJson(Map<String, dynamic> json) =>
    ProfileBody()
      ..firstName = json['firstName'] as String?
      ..dateOfBirth = json['dateOfBirth'] as String?
      ..avatarUrl = json['avatarUrl'] as String?
      ..languageCode = json['languageCode'] as String?
      ..country = json['country'] as String?
      ..city = json['city'] as String?
      ..postalAddress = json['postalAddress'] as String?;

Map<String, dynamic> _$ProfileBodyToJson(ProfileBody instance) =>
    <String, dynamic>{
      if (instance.firstName case final value?) 'firstName': value,
      if (instance.dateOfBirth case final value?) 'dateOfBirth': value,
      if (instance.avatarUrl case final value?) 'avatarUrl': value,
      if (instance.languageCode case final value?) 'languageCode': value,
      if (instance.country case final value?) 'country': value,
      if (instance.city case final value?) 'city': value,
      if (instance.postalAddress case final value?) 'postalAddress': value,
    };
