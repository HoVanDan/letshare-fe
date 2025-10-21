// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onboarding_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OnboardingModel _$OnboardingModelFromJson(Map<String, dynamic> json) =>
    OnboardingModel()
      ..gender = json['gender'] as String?
      ..transportation = json['transportation'] as String?
      ..homeArea = json['homeArea'] as String?
      ..householdSize = (json['householdSize'] as num?)?.toInt()
      ..dailyCommute = json['dailyCommute'] as String?
      ..electricity = json['electricityConsumption'] as String?
      ..gasConsumption = json['gasConsumption'] as String?
      ..photoUrl = json['photoUrl'] as String?
      ..foodPreferences =
          (json['foodPreferences'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList();

Map<String, dynamic> _$OnboardingModelToJson(
  OnboardingModel instance,
) => <String, dynamic>{
  if (instance.gender case final value?) 'gender': value,
  if (instance.transportation case final value?) 'transportation': value,
  if (instance.homeArea case final value?) 'homeArea': value,
  if (instance.householdSize case final value?) 'householdSize': value,
  if (instance.dailyCommute case final value?) 'dailyCommute': value,
  if (instance.electricity case final value?) 'electricityConsumption': value,
  if (instance.gasConsumption case final value?) 'gasConsumption': value,
  if (instance.photoUrl case final value?) 'photoUrl': value,
  if (instance.foodPreferences case final value?) 'foodPreferences': value,
};
