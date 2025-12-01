import 'package:json_annotation/json_annotation.dart';

part 'typing_indicator_model.g.dart';

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class TypingIndicatorModel {
  @JsonKey(name: 'groupId')
  String? groupId;

  @JsonKey(name: 'userId')
  String? userId;

  @JsonKey(name: 'userName')
  String? userName;

  @JsonKey(name: 'userAvatar')
  String? userAvatar;

  @JsonKey(name: 'isTyping')
  bool? isTyping;

  TypingIndicatorModel({
    this.groupId,
    this.userId,
    this.userName,
    this.userAvatar,
    this.isTyping = false,
  });

  factory TypingIndicatorModel.fromJson(Map<String, dynamic> json) =>
      _$TypingIndicatorModelFromJson(json);

  Map<String, dynamic> toJson() => _$TypingIndicatorModelToJson(this);
}
