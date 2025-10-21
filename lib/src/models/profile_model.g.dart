// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileModel _$ProfileModelFromJson(Map<String, dynamic> json) =>
    ProfileModel()
      ..id = json['id'] as String?
      ..firstName = json['firstName'] as String?
      ..dateOfBirth = Utilities.fromJsonDate(json['dateOfBirth'] as String?)
      ..avatarUrl = json['avatarUrl'] as String?
      ..languageCode = json['languageCode'] as String?
      ..isPrivate = json['isPrivate'] as bool?
      ..country = json['country'] as String?
      ..city = json['city'] as String?
      ..postalAddress = json['postalAddress'] as String?;

Map<String, dynamic> _$ProfileModelToJson(ProfileModel instance) =>
    <String, dynamic>{
      if (instance.id case final value?) 'id': value,
      if (instance.firstName case final value?) 'firstName': value,
      if (Utilities.toJsonDate(instance.dateOfBirth) case final value?)
        'dateOfBirth': value,
      if (instance.avatarUrl case final value?) 'avatarUrl': value,
      if (instance.languageCode case final value?) 'languageCode': value,
      if (instance.isPrivate case final value?) 'isPrivate': value,
      if (instance.country case final value?) 'country': value,
      if (instance.city case final value?) 'city': value,
      if (instance.postalAddress case final value?) 'postalAddress': value,
    };
