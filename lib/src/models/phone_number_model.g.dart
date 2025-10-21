// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'phone_number_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PhoneNumberModel _$PhoneNumberModelFromJson(Map<String, dynamic> json) =>
    PhoneNumberModel()
      ..countryCode = json['countryCode'] as String?
      ..nationalNumber = json['nationalNumber'] as String?;

Map<String, dynamic> _$PhoneNumberModelToJson(PhoneNumberModel instance) =>
    <String, dynamic>{
      if (instance.countryCode case final value?) 'countryCode': value,
      if (instance.nationalNumber case final value?) 'nationalNumber': value,
    };
