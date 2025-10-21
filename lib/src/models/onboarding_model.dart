import 'package:json_annotation/json_annotation.dart';

part 'onboarding_model.g.dart';

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class OnboardingModel {
  @JsonKey(name: 'gender')
  String? gender;

  @JsonKey(name: 'transportation')
  String? transportation;

  @JsonKey(name: 'homeArea')
  String? homeArea;

  @JsonKey(name: 'householdSize')
  int? householdSize;

  @JsonKey(name: 'dailyCommute')
  String? dailyCommute;

  @JsonKey(name: 'electricityConsumption')
  String? electricity;

  @JsonKey(name: 'gasConsumption')
  String? gasConsumption;

  @JsonKey(name: 'photoUrl')
  String? photoUrl;

  @JsonKey(name: 'foodPreferences')
  List<String>? foodPreferences;

  OnboardingModel();

  factory OnboardingModel.fromJson(Map<String, dynamic> json) =>
      _$OnboardingModelFromJson(json);

  Map<String, dynamic> toJson() => _$OnboardingModelToJson(this);
}
