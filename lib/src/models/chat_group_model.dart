import 'package:json_annotation/json_annotation.dart';

part 'chat_group_model.g.dart';

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class ChatGroupModel {
  @JsonKey(name: 'id')
  String? id;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'description')
  String? description;

  @JsonKey(name: 'avatar')
  String? avatar;

  @JsonKey(name: 'coverImage')
  String? coverImage;

  @JsonKey(name: 'memberIds')
  List<String>? memberIds;

  @JsonKey(name: 'memberCount')
  int? memberCount;

  @JsonKey(name: 'lastMessage')
  String? lastMessage;

  @JsonKey(name: 'lastMessageTime')
  String? lastMessageTime;

  @JsonKey(name: 'unreadCount')
  int? unreadCount;

  @JsonKey(name: 'createdBy')
  String? createdBy;

  @JsonKey(name: 'createdAt')
  String? createdAt;

  @JsonKey(name: 'updatedAt')
  String? updatedAt;

  ChatGroupModel({
    this.id,
    this.name,
    this.description,
    this.avatar,
    this.coverImage,
    this.memberIds,
    this.memberCount,
    this.lastMessage,
    this.lastMessageTime,
    this.unreadCount = 0,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
  });

  factory ChatGroupModel.fromJson(Map<String, dynamic> json) =>
      _$ChatGroupModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChatGroupModelToJson(this);
}
