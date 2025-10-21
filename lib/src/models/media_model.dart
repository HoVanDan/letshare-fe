import 'package:json_annotation/json_annotation.dart';

part 'media_model.g.dart';

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class MediaModel {
  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'url')
  String? url;

  @JsonKey(name: 'imageUrl')
  String? imageUrl;

  @JsonKey(name: 'type')
  String? type;

  @JsonKey(includeFromJson: false)
  String? path;

  @JsonKey(includeFromJson: false)
  int index = 0;

  @JsonKey(includeFromJson: false)
  bool isLoading = false;

  MediaModel();

  factory MediaModel.fromJson(Map<String, dynamic> json) =>
      _$MediaModelFromJson(json);

  Map<String, dynamic> toJson() => _$MediaModelToJson(this);
}
