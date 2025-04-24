class SignupSuccessState {
  const SignupSuccessState({
    this.isLoading = false,
  });

  final bool isLoading;

  SignupSuccessState copyWith({
    bool? isLoading,
  }) {
    return SignupSuccessState(
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
