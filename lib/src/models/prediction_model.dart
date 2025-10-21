import 'package:json_annotation/json_annotation.dart';

part 'prediction_model.g.dart';

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class PredictionModel {
  @JsonKey(name: 'placeId')
  String? placeId;

  @JsonKey(name: 'description')
  String? description;

  @JsonKey(name: 'mainText')
  String? mainText;

  @JsonKey(name: 'secondaryText')
  String? secondaryText;

  @JsonKey(includeFromJson: false, includeToJson: false)
  bool isLoading = false;

  PredictionModel();

  factory PredictionModel.fromJson(Map<String, dynamic> json) =>
      _$PredictionModelFromJson(json);

  Map<String, dynamic> toJson() => _$PredictionModelToJson(this);
}
