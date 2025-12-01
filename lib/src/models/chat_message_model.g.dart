// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatMessageModel _$ChatMessageModelFromJson(Map<String, dynamic> json) =>
    ChatMessageModel(
      id: json['id'] as String?,
      groupId: json['groupId'] as String?,
      senderId: json['senderId'] as String?,
      senderName: json['senderName'] as String?,
      senderAvatar: json['senderAvatar'] as String?,
      message: json['message'] as String?,
      messageType: json['messageType'] as String? ?? 'text',
      attachments:
          (json['attachments'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList(),
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
    );

Map<String, dynamic> _$ChatMessageModelToJson(ChatMessageModel instance) =>
    <String, dynamic>{
      if (instance.id case final value?) 'id': value,
      if (instance.groupId case final value?) 'groupId': value,
      if (instance.senderId case final value?) 'senderId': value,
      if (instance.senderName case final value?) 'senderName': value,
      if (instance.senderAvatar case final value?) 'senderAvatar': value,
      if (instance.message case final value?) 'message': value,
      if (instance.messageType case final value?) 'messageType': value,
      if (instance.attachments case final value?) 'attachments': value,
      if (instance.createdAt case final value?) 'createdAt': value,
      if (instance.updatedAt case final value?) 'updatedAt': value,
    };
