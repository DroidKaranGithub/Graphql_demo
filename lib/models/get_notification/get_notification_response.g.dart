// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_notification_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetNotificationResponseImpl _$$GetNotificationResponseImplFromJson(
        Map<String, dynamic> json,) =>
    _$GetNotificationResponseImpl(
      data: json['data'] == null
          ? null
          : NotificationData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$GetNotificationResponseImplToJson(
        _$GetNotificationResponseImpl instance,) =>
    <String, dynamic>{
      'data': instance.data,
    };

_$NotificationDataImpl _$$NotificationDataImplFromJson(
        Map<String, dynamic> json,) =>
    _$NotificationDataImpl(
      getNotificationList: json['getNotificationList'] == null
          ? null
          : GetNotificationList.fromJson(
              json['getNotificationList'] as Map<String, dynamic>,),
    );

Map<String, dynamic> _$$NotificationDataImplToJson(
        _$NotificationDataImpl instance,) =>
    <String, dynamic>{
      'getNotificationList': instance.getNotificationList,
    };

_$GetNotificationListImpl _$$GetNotificationListImplFromJson(
        Map<String, dynamic> json,) =>
    _$GetNotificationListImpl(
      notifications: (json['notifications'] as List<dynamic>?)
          ?.map((e) => AppNotification.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$GetNotificationListImplToJson(
        _$GetNotificationListImpl instance,) =>
    <String, dynamic>{
      'notifications': instance.notifications,
    };

_$AppNotificationImpl _$$AppNotificationImplFromJson(
        Map<String, dynamic> json,) =>
    _$AppNotificationImpl(
      id: json['id'] as String?,
      title: json['title'] as String?,
      message: json['message'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      eventType: json['eventType'] as String?,
      eventId: json['eventId'] as String?,
      eventName: json['eventName'] as String?,
      timePeriod: json['timePeriod'] as String?,
      readStatus: json['readStatus'] as String?,
    );

Map<String, dynamic> _$$AppNotificationImplToJson(
        _$AppNotificationImpl instance,) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'message': instance.message,
      'createdAt': instance.createdAt?.toIso8601String(),
      'eventType': instance.eventType,
      'eventId': instance.eventId,
      'eventName': instance.eventName,
      'timePeriod': instance.timePeriod,
      'readStatus': instance.readStatus,
    };
