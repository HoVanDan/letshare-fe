// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prediction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PredictionModel _$PredictionModelFromJson(Map<String, dynamic> json) =>
    PredictionModel()
      ..placeId = json['placeId'] as String?
      ..description = json['description'] as String?
      ..mainText = json['mainText'] as String?
      ..secondaryText = json['secondaryText'] as String?;

Map<String, dynamic> _$PredictionModelToJson(PredictionModel instance) =>
    <String, dynamic>{
      if (instance.placeId case final value?) 'placeId': value,
      if (instance.description case final value?) 'description': value,
      if (instance.mainText case final value?) 'mainText': value,
      if (instance.secondaryText case final value?) 'secondaryText': value,
    };
