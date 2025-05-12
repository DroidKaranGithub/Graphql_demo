class SubscribeChatState {
  const SubscribeChatState({
    this.isSubscribePage = false,
    this.isConfirmed = false,
    this.dragPosition = 0.0,
  });

  final bool isSubscribePage;
  final bool isConfirmed;
  final double dragPosition;

  SubscribeChatState copyWith({
    bool? isSubscribePage,
    bool? isConfirmed,
    double? dragPosition,
  }) {
    return SubscribeChatState(
      isSubscribePage: isSubscribePage ?? this.isSubscribePage,
      isConfirmed: isConfirmed ?? this.isConfirmed,
      dragPosition: dragPosition ?? this.dragPosition,
    );
  }
}
