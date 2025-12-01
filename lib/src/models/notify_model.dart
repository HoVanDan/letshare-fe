import 'package:json_annotation/json_annotation.dart';
import 'package:letshare/src/utils/utils.dart';

part 'notify_model.g.dart';

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class NotifyModel {
  @JsonKey(name: 'id')
  String? id;

  @JsonKey(name: 'title')
  String? title;

  @JsonKey(name: 'body')
  String? body;

  @JsonKey(
    name: 'readAt',
    fromJson: Utilities.fromJsonDate,
    toJson: Utilities.toJsonDate,
  )
  DateTime? readAt;

  @JsonKey(
    name: 'createdAt',
    fromJson: Utilities.fromJsonDate,
    toJson: Utilities.toJsonDate,
  )
  DateTime? createdAt;

  NotifyModel();

  factory NotifyModel.fromJson(Map<String, dynamic> json) =>
      _$NotifyModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotifyModelToJson(this);
}
