class NotificationState {
  const NotificationState({
    this.isLoading = false,
    this.notificationList = const {},
    this.errorMessage = '',
  });
  final bool isLoading;
  final Map<String, dynamic> notificationList; // Adjust type as needed
  final String errorMessage;
  NotificationState copyWith({
    bool? isLoading,
    Map<String, dynamic>? notificationList,
    String? errorMessage,
  }) {
    return NotificationState(
      isLoading: isLoading ?? this.isLoading,
      notificationList: notificationList ?? this.notificationList,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
