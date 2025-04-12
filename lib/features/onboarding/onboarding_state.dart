class OnboardingState {
  const OnboardingState({
    this.isLoading = false,
  });

  final bool isLoading;

  OnboardingState copyWith({
    bool? isLoading,
  }) {
    return OnboardingState(
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
