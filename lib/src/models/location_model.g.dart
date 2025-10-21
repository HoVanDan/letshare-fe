// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocationModel _$LocationModelFromJson(Map<String, dynamic> json) =>
    LocationModel()
      ..id = json['id'] as String?
      ..placeId = json['placeId'] as String?
      ..name = json['name'] as String?
      ..address = json['address'] as String?
      ..latitude = (json['latitude'] as num?)?.toDouble()
      ..longitude = (json['longitude'] as num?)?.toDouble()
      ..houseNumber = json['houseNumber'] as String?
      ..street = json['street'] as String?
      ..postcode = json['postcode'] as String?
      ..municipality = json['municipality'] as String?
      ..formattedAddress = json['formattedAddress'] as String?;

Map<String, dynamic> _$LocationModelToJson(
  LocationModel instance,
) => <String, dynamic>{
  if (instance.id case final value?) 'id': value,
  if (instance.placeId case final value?) 'placeId': value,
  if (instance.name case final value?) 'name': value,
  if (instance.address case final value?) 'address': value,
  if (instance.latitude case final value?) 'latitude': value,
  if (instance.longitude case final value?) 'longitude': value,
  if (instance.houseNumber case final value?) 'houseNumber': value,
  if (instance.street case final value?) 'street': value,
  if (instance.postcode case final value?) 'postcode': value,
  if (instance.municipality case final value?) 'municipality': value,
  if (instance.formattedAddress case final value?) 'formattedAddress': value,
};
