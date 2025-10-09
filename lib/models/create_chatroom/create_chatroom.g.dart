// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_chatroom.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CreateChatroomResponseImpl _$$CreateChatroomResponseImplFromJson(
        Map<String, dynamic> json,) =>
    _$CreateChatroomResponseImpl(
      data: json['data'] == null
          ? null
          : CreateChatroomData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$CreateChatroomResponseImplToJson(
        _$CreateChatroomResponseImpl instance,) =>
    <String, dynamic>{
      'data': instance.data,
    };

_$CreateChatroomDataImpl _$$CreateChatroomDataImplFromJson(
        Map<String, dynamic> json,) =>
    _$CreateChatroomDataImpl(
      createChatroom: json['createChatroom'] == null
          ? null
          : CreateChatroom.fromJson(
              json['createChatroom'] as Map<String, dynamic>,),
    );

Map<String, dynamic> _$$CreateChatroomDataImplToJson(
        _$CreateChatroomDataImpl instance,) =>
    <String, dynamic>{
      'createChatroom': instance.createChatroom,
    };

_$CreateChatroomImpl _$$CreateChatroomImplFromJson(Map<String, dynamic> json) =>
    _$CreateChatroomImpl(
      error: json['error'] == null
          ? null
          : CreateChatroomError.fromJson(json['error'] as Map<String, dynamic>),
      id: json['id'] as String?,
      status: $enumDecodeNullable(_$CreateChatroomStatusEnumMap, json['status'],
          unknownValue: CreateChatroomStatus.unknown,),
    );

Map<String, dynamic> _$$CreateChatroomImplToJson(
        _$CreateChatroomImpl instance,) =>
    <String, dynamic>{
      'error': instance.error,
      'id': instance.id,
      'status': _$CreateChatroomStatusEnumMap[instance.status],
    };

const _$CreateChatroomStatusEnumMap = {
  CreateChatroomStatus.success: 'SUCCESS',
  CreateChatroomStatus.failed: 'FAILED',
  CreateChatroomStatus.error: 'ERROR',
  CreateChatroomStatus.pending: 'PENDING',
  CreateChatroomStatus.unknown: 'unknown',
};

_$CreateChatroomErrorImpl _$$CreateChatroomErrorImplFromJson(
        Map<String, dynamic> json,) =>
    _$CreateChatroomErrorImpl(
      code: json['code'] as String?,
      httpStatus: (json['httpStatus'] as num?)?.toInt(),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$$CreateChatroomErrorImplToJson(
        _$CreateChatroomErrorImpl instance,) =>
    <String, dynamic>{
      'code': instance.code,
      'httpStatus': instance.httpStatus,
      'message': instance.message,
    };
