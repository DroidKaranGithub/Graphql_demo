import 'package:freezed_annotation/freezed_annotation.dart';

part 'send_message_response.freezed.dart';
part 'send_message_response.g.dart';

@freezed
class SendMessageResponse with _$SendMessageResponse {
  const factory SendMessageResponse({
    SendMessageData? data,
  }) = _SendMessageResponse;

  factory SendMessageResponse.fromJson(Map<String, dynamic> json) =>
      _$SendMessageResponseFromJson(json);
}

@freezed
class SendMessageData with _$SendMessageData {
  const factory SendMessageData({
    SendMessageResult? sendMessage,
  }) = _SendMessageData;

  factory SendMessageData.fromJson(Map<String, dynamic> json) =>
      _$SendMessageDataFromJson(json);
}

@freezed
class SendMessageResult with _$SendMessageResult {
  const factory SendMessageResult({
    SendMessageError? error,
    String? status,
  }) = _SendMessageResult;

  factory SendMessageResult.fromJson(Map<String, dynamic> json) =>
      _$SendMessageResultFromJson(json);
}

@freezed
class SendMessageError with _$SendMessageError {
  const factory SendMessageError({
    String? code,
    int? httpStatus,
    String? message,
  }) = _SendMessageError;

  factory SendMessageError.fromJson(Map<String, dynamic> json) =>
      _$SendMessageErrorFromJson(json);
}
