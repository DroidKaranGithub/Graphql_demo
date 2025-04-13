class ProfileCompleteState {
  final int currentStep;
  final String? selectedImagePath;

  const ProfileCompleteState({
    this.currentStep = 1,
    this.selectedImagePath,
  });

  ProfileCompleteState copyWith({
    int? currentStep,
    String? selectedImagePath,
  }) {
    return ProfileCompleteState(
      currentStep: currentStep ?? this.currentStep,
      selectedImagePath: selectedImagePath ?? this.selectedImagePath,
    );
  }
}
