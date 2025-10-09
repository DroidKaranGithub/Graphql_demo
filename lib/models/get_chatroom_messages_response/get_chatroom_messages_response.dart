import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_chatroom_messages_response.freezed.dart';
part 'get_chatroom_messages_response.g.dart';

@freezed
class GetChatroomMessagesResponse with _$GetChatroomMessagesResponse {
  const factory GetChatroomMessagesResponse({
    ChatroomMessagesData? data,
  }) = _GetChatroomMessagesResponse;

  factory GetChatroomMessagesResponse.fromJson(Map<String, dynamic> json) =>
      _$GetChatroomMessagesResponseFromJson(json);
}

@freezed
class ChatroomMessagesData with _$ChatroomMessagesData {
  const factory ChatroomMessagesData({
    List<ChatMessage>? getChatroomMessages,
  }) = _ChatroomMessagesData;

  factory ChatroomMessagesData.fromJson(Map<String, dynamic> json) =>
      _$ChatroomMessagesDataFromJson(json);
}

@freezed
class ChatMessage with _$ChatMessage {
  const factory ChatMessage({
    String? audio,
    String? chatroomId,
    String? contentType,
    DateTime? createdAt,
    String? kind,
    String? messageId,
    String? relatedMessageId,
    String? text,
    String? video,
  }) = _ChatMessage;

  factory ChatMessage.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageFromJson(json);
}
