class WelcomeState {
  final String userName;
  final String userHandle;
  final bool isLoading;

  const WelcomeState({
    this.userName = '',
    this.userHandle = '',
    this.isLoading = false,
  });

  WelcomeState copyWith({
    String? userName,
    String? userHandle,
    bool? isLoading,
  }) {
    return WelcomeState(
      userName: userName ?? this.userName,
      userHandle: userHandle ?? this.userHandle,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
