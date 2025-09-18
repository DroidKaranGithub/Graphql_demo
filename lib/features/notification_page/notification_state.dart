import 'package:flutter_avatar_connex/models/get_notification/get_notification_response.dart';

class NotificationState {
  const NotificationState({
    this.isLoading = false,
    this.notificationList,
    this.errorMessage = '',
  });
  final bool isLoading;
  final GetNotificationResponse? notificationList; // Adjust type as needed
  final String errorMessage;
  NotificationState copyWith({
    bool? isLoading,
    GetNotificationResponse? notificationList,
    String? errorMessage,
  }) {
    return NotificationState(
      isLoading: isLoading ?? this.isLoading,
      notificationList: notificationList ?? this.notificationList,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
