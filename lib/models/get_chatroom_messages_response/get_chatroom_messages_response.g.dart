// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_chatroom_messages_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetChatroomMessagesResponseImpl _$$GetChatroomMessagesResponseImplFromJson(
        Map<String, dynamic> json,) =>
    _$GetChatroomMessagesResponseImpl(
      data: json['data'] == null
          ? null
          : ChatroomMessagesData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$GetChatroomMessagesResponseImplToJson(
        _$GetChatroomMessagesResponseImpl instance,) =>
    <String, dynamic>{
      'data': instance.data,
    };

_$ChatroomMessagesDataImpl _$$ChatroomMessagesDataImplFromJson(
        Map<String, dynamic> json,) =>
    _$ChatroomMessagesDataImpl(
      getChatroomMessages: (json['getChatroomMessages'] as List<dynamic>?)
          ?.map((e) => ChatMessage.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$ChatroomMessagesDataImplToJson(
        _$ChatroomMessagesDataImpl instance,) =>
    <String, dynamic>{
      'getChatroomMessages': instance.getChatroomMessages,
    };

_$ChatMessageImpl _$$ChatMessageImplFromJson(Map<String, dynamic> json) =>
    _$ChatMessageImpl(
      audio: json['audio'] as String?,
      chatroomId: json['chatroomId'] as String?,
      contentType: json['contentType'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      kind: json['kind'] as String?,
      messageId: json['messageId'] as String?,
      relatedMessageId: json['relatedMessageId'] as String?,
      text: json['text'] as String?,
      video: json['video'] as String?,
    );

Map<String, dynamic> _$$ChatMessageImplToJson(_$ChatMessageImpl instance) =>
    <String, dynamic>{
      'audio': instance.audio,
      'chatroomId': instance.chatroomId,
      'contentType': instance.contentType,
      'createdAt': instance.createdAt?.toIso8601String(),
      'kind': instance.kind,
      'messageId': instance.messageId,
      'relatedMessageId': instance.relatedMessageId,
      'text': instance.text,
      'video': instance.video,
    };
