class WelcomeState {

  const WelcomeState({
    this.userName = '',
    this.userHandle = '',
    this.isLoading = false,
  });
  final String userName;
  final String userHandle;
  final bool isLoading;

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
