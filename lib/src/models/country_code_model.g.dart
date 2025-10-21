// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'country_code_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CountryCodeModel _$CountryCodeModelFromJson(Map<String, dynamic> json) =>
    CountryCodeModel()
      ..id = json['id'] as String?
      ..name = json['name'] as String?
      ..nameFr = json['nameFr'] as String?
      ..flagUri = json['flagUri'] as String?
      ..code = json['code'] as String?
      ..dialCode = json['dialCode'] as String?;

Map<String, dynamic> _$CountryCodeModelToJson(CountryCodeModel instance) =>
    <String, dynamic>{
      if (instance.id case final value?) 'id': value,
      if (instance.name case final value?) 'name': value,
      if (instance.nameFr case final value?) 'nameFr': value,
      if (instance.flagUri case final value?) 'flagUri': value,
      if (instance.code case final value?) 'code': value,
      if (instance.dialCode case final value?) 'dialCode': value,
    };
