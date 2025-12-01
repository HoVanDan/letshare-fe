import 'package:json_annotation/json_annotation.dart';

part 'chat_message_model.g.dart';

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class ChatMessageModel {
  @JsonKey(name: 'id')
  String? id;

  @JsonKey(name: 'groupId')
  String? groupId;

  @JsonKey(name: 'senderId')
  String? senderId;

  @JsonKey(name: 'senderName')
  String? senderName;

  @JsonKey(name: 'senderAvatar')
  String? senderAvatar;

  @JsonKey(name: 'message')
  String? message;

  @JsonKey(name: 'messageType')
  String? messageType; // text, image, video, file

  @JsonKey(name: 'attachments')
  List<String>? attachments;

  @JsonKey(name: 'createdAt')
  String? createdAt;

  @JsonKey(name: 'updatedAt')
  String? updatedAt;

  @JsonKey(includeFromJson: false, includeToJson: false)
  bool isSender = false;

  ChatMessageModel({
    this.id,
    this.groupId,
    this.senderId,
    this.senderName,
    this.senderAvatar,
    this.message,
    this.messageType = 'text',
    this.attachments,
    this.createdAt,
    this.updatedAt,
    this.isSender = false,
  });

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChatMessageModelToJson(this);
}
