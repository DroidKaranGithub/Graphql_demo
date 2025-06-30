class OtpState {
  // Error message

  const OtpState({
    this.email = 'nat*******@gma**.com',
    this.phone = '+886***522741',
    this.otpCode = const ['', '', '', '', '', ''],
    this.hasError = false,
    this.errorMessage = '',
  });
  final String email;
  final String phone;
  final List<String> otpCode;
  final bool hasError;
  final String errorMessage;

  String get fullOtpCode => otpCode.join();

  bool get isOtpComplete => otpCode.every((digit) => digit.isNotEmpty);

  OtpState copyWith({
    String? email,
    String? phone,
    List<String>? otpCode,
    bool? hasError,
    String? errorMessage,
  }) {
    return OtpState(
      email: email ?? this.email,
      phone: phone ?? this.phone,
      otpCode: otpCode ?? this.otpCode,
      hasError: hasError ?? this.hasError,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
