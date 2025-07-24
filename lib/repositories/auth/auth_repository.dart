abstract class AuthRepository {
  Future<bool> isLoggedIn();

  Future<void> logout();

  Future<Map<String, dynamic>> login({
    required String username,
    required String password,
  });

  Future<bool> sendEmailOtp({required String loginId});
  Future<bool> sendSmsOtp({required String loginId});

  Future<bool> verifySmsOtp({
    required String loginId,
    required String code,
  });

  Future<bool> verifyEmailOtp({
    required String loginId,
    required String code,
  });

  // OTP type getter
  String? get otpType;
  
  // Set OTP type
  void setOtpType(String otpType);
}
