// get_notification_response.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_notification_response.freezed.dart';
part 'get_notification_response.g.dart';

@freezed
class GetNotificationResponse with _$GetNotificationResponse {
  const factory GetNotificationResponse({
    NotificationData? data,
  }) = _GetNotificationResponse;

  factory GetNotificationResponse.fromJson(Map<String, dynamic> json) =>
      _$GetNotificationResponseFromJson(json);
}

@freezed
class NotificationData with _$NotificationData {
  const factory NotificationData({
    GetNotificationList? getNotificationList,
  }) = _NotificationData;

  factory NotificationData.fromJson(Map<String, dynamic> json) =>
      _$NotificationDataFromJson(json);
}

@freezed
class GetNotificationList with _$GetNotificationList {
  const factory GetNotificationList({
    List<AppNotification>? notifications,
  }) = _GetNotificationList;

  factory GetNotificationList.fromJson(Map<String, dynamic> json) =>
      _$GetNotificationListFromJson(json);
}

/// Use AppNotification to avoid conflict with Flutter's [Notification] class.
@freezed
class AppNotification with _$AppNotification {
  const factory AppNotification({
    String? id,
    String? title,
    String? message,
    DateTime? createdAt,
    String? eventType,
    String? eventId,
    String? eventName,
    String? timePeriod,
    String? readStatus,
  }) = _AppNotification;

  factory AppNotification.fromJson(Map<String, dynamic> json) =>
      _$AppNotificationFromJson(json);
}
