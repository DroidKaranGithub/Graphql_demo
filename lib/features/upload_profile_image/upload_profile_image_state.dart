class UploadProfileImageState {
  const UploadProfileImageState({
    this.currentStep = 1,
    this.selectedImagePath,
  });

  final int currentStep;
  final String? selectedImagePath;

  UploadProfileImageState copyWith({
    int? currentStep,
    String? selectedImagePath,
  }) {
    return UploadProfileImageState(
      currentStep: currentStep ?? this.currentStep,
      selectedImagePath: selectedImagePath ?? this.selectedImagePath,
    );
  }
}
