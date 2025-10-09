import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_chatroom.freezed.dart';
part 'create_chatroom.g.dart';

@freezed
class CreateChatroomResponse with _$CreateChatroomResponse {
  const factory CreateChatroomResponse({
    CreateChatroomData? data,
  }) = _CreateChatroomResponse;

  factory CreateChatroomResponse.fromJson(Map<String, dynamic> json) =>
      _$CreateChatroomResponseFromJson(json);
}

@freezed
class CreateChatroomData with _$CreateChatroomData {
  const factory CreateChatroomData({
    CreateChatroom? createChatroom,
  }) = _CreateChatroomData;

  factory CreateChatroomData.fromJson(Map<String, dynamic> json) =>
      _$CreateChatroomDataFromJson(json);
}

@freezed
class CreateChatroom with _$CreateChatroom {
  const factory CreateChatroom({
    CreateChatroomError? error,
    String? id,
    CreateChatroomStatus? status,
  }) = _CreateChatroom;

  factory CreateChatroom.fromJson(Map<String, dynamic> json) =>
      _$CreateChatroomFromJson(json);
}

@freezed
class CreateChatroomError with _$CreateChatroomError {
  const factory CreateChatroomError({
    String? code,
    int? httpStatus,
    String? message,
  }) = _CreateChatroomError;

  factory CreateChatroomError.fromJson(Map<String, dynamic> json) =>
      _$CreateChatroomErrorFromJson(json);
}

enum CreateChatroomStatus {
  @JsonValue('SUCCESS') success,
  @JsonValue('FAILED') failed,
  @JsonValue('ERROR') error,
  @JsonValue('PENDING') pending,
  unknown,
}
