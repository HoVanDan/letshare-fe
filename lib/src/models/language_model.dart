import 'package:json_annotation/json_annotation.dart';

part 'language_model.g.dart';

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class LanguageModel {
  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'code', defaultValue: 'fr')
  String code = 'fr';

  @JsonKey(name: 'flag')
  String? flag;

  @JsonKey(includeFromJson: false, includeToJson: false)
  bool isCurrent = false;


  LanguageModel();

  factory LanguageModel.fromJson(Map<String, dynamic> json) =>
      _$LanguageModelFromJson(json);

  Map<String, dynamic> toJson() => _$LanguageModelToJson(this);
}