class SignupState {
  const SignupState({
    this.isLoading = false,
  });

  final bool isLoading;

  SignupState copyWith({
    bool? isLoading,
  }) {
    return SignupState(
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
