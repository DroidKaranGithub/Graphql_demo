class VerifyPhoneState {
  final int currentStep;
  final String phoneNumber;
  final String otpCode;
  final bool isLoading;
  final bool isSuccess;

  VerifyPhoneState({
    this.currentStep = 1,
    this.phoneNumber = '',
    this.otpCode = '',
    this.isLoading = false,
    this.isSuccess = false,
  });

  VerifyPhoneState copyWith({
    int? currentStep,
    String? phoneNumber,
    String? otpCode,
    bool? isLoading,
    bool? isSuccess,
  }) {
    return VerifyPhoneState(
      currentStep: currentStep ?? this.currentStep,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      otpCode: otpCode ?? this.otpCode,
      isLoading: isLoading ?? this.isLoading,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}
