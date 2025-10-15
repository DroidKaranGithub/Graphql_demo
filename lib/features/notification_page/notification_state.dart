import 'package:flutter_avatar_connex/features/notification_page/graphql/queries/get_notification_list.graphql.dart';

class NotificationState {
  const NotificationState({
    this.isLoading = false,
    this.newNotificationList = const [],
    this.errorMessage = '',
  });
  final bool isLoading;
  final List<Query$GetNotificationList$getNotificationList$notifications>?
      newNotificationList; // Adjust type as needed
  final String errorMessage;
  NotificationState copyWith({
    bool? isLoading,
    List<Query$GetNotificationList$getNotificationList$notifications>?
        newNotificationList,
    String? errorMessage,
  }) {
    return NotificationState(
      isLoading: isLoading ?? this.isLoading,
      newNotificationList: newNotificationList ?? this.newNotificationList,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
