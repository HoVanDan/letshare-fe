import 'package:json_annotation/json_annotation.dart';

part 'common_model.g.dart';

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class CommonModel {
  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'title')
  String? title;

  @JsonKey(name: 'description')
  String? description;

  @JsonKey(name: 'url')
  String? url;

  @JsonKey(name: 'value')
  String? value;

  @JsonKey(includeFromJson: false, includeToJson: false)
  bool isSelected = false;

  @JsonKey(includeFromJson: false, includeToJson: false)
  bool isLoading = false;

  CommonModel();

  factory CommonModel.fromJson(Map<String, dynamic> json) =>
      _$CommonModelFromJson(json);

  Map<String, dynamic> toJson() => _$CommonModelToJson(this);
}
