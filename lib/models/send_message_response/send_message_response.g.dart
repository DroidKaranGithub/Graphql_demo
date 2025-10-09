// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_message_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SendMessageResponseImpl _$$SendMessageResponseImplFromJson(
        Map<String, dynamic> json,) =>
    _$SendMessageResponseImpl(
      data: json['data'] == null
          ? null
          : SendMessageData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$SendMessageResponseImplToJson(
        _$SendMessageResponseImpl instance,) =>
    <String, dynamic>{
      'data': instance.data,
    };

_$SendMessageDataImpl _$$SendMessageDataImplFromJson(
        Map<String, dynamic> json,) =>
    _$SendMessageDataImpl(
      sendMessage: json['sendMessage'] == null
          ? null
          : SendMessageResult.fromJson(
              json['sendMessage'] as Map<String, dynamic>,),
    );

Map<String, dynamic> _$$SendMessageDataImplToJson(
        _$SendMessageDataImpl instance,) =>
    <String, dynamic>{
      'sendMessage': instance.sendMessage,
    };

_$SendMessageResultImpl _$$SendMessageResultImplFromJson(
        Map<String, dynamic> json,) =>
    _$SendMessageResultImpl(
      error: json['error'] == null
          ? null
          : SendMessageError.fromJson(json['error'] as Map<String, dynamic>),
      status: json['status'] as String?,
    );

Map<String, dynamic> _$$SendMessageResultImplToJson(
        _$SendMessageResultImpl instance,) =>
    <String, dynamic>{
      'error': instance.error,
      'status': instance.status,
    };

_$SendMessageErrorImpl _$$SendMessageErrorImplFromJson(
        Map<String, dynamic> json,) =>
    _$SendMessageErrorImpl(
      code: json['code'] as String?,
      httpStatus: (json['httpStatus'] as num?)?.toInt(),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$$SendMessageErrorImplToJson(
        _$SendMessageErrorImpl instance,) =>
    <String, dynamic>{
      'code': instance.code,
      'httpStatus': instance.httpStatus,
      'message': instance.message,
    };
