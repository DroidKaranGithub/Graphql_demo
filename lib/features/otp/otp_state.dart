class OtpState {
  final String email;
  final List<String> otpCode; // 存儲 6 位數的驗證碼
  final bool hasError; // 是否有錯誤
  final String errorMessage; // 錯誤訊息

  const OtpState({
    this.email = 'day***@email.com', // 預設值為假資料
    this.otpCode = const ['', '', '', '', '', ''], // 初始化為 6 個空字符串
    this.hasError = false,
    this.errorMessage = '',
  });

  // 取得完整的 OTP 碼
  String get fullOtpCode => otpCode.join();

  // 檢查 OTP 碼是否已完成
  bool get isOtpComplete => otpCode.every((digit) => digit.isNotEmpty);

  OtpState copyWith({
    String? email,
    List<String>? otpCode,
    bool? hasError,
    String? errorMessage,
  }) {
    return OtpState(
      email: email ?? this.email,
      otpCode: otpCode ?? this.otpCode,
      hasError: hasError ?? this.hasError,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
