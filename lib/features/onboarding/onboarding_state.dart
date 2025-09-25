class OnboardingState {
  const OnboardingState({
    this.isLoading = false,
    this.isAcceptAndContinueClicked = false,
  });

  final bool isLoading;
  final bool isAcceptAndContinueClicked;

  OnboardingState copyWith({
    bool? isLoading,
    bool? isAcceptAndContinueClicked,
  }) {
    return OnboardingState(
      isLoading: isLoading ?? this.isLoading,
      isAcceptAndContinueClicked:
          isAcceptAndContinueClicked ?? this.isAcceptAndContinueClicked,
    );
  }
}
