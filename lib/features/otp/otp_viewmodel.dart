import 'package:flutter_avatar_connex/features/otp/otp_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OtpViewModel extends StateNotifier<OtpState> {
  OtpViewModel() : super(const OtpState());

  // 設置使用者的 email
  void setEmail(String email) {
    state = state.copyWith(email: email);
  }

  // 更新特定位置的 OTP 碼
  void updateOtpDigit(int index, String digit) {
    if (index < 0 || index >= 6) return; // 確保索引在有效範圍內

    final newOtpCode = List<String>.from(state.otpCode);
    newOtpCode[index] = digit;
    state = state.copyWith(otpCode: newOtpCode);
  }
  
  // 設置錯誤訊息
  void setError(String message) {
    state = state.copyWith(hasError: true, errorMessage: message);
  }
  
  // 清除錯誤訊息
  void clearError() {
    state = state.copyWith(hasError: false, errorMessage: '');
  }

  // 驗證 OTP 碼
  Future<Map<String, dynamic>> verifyOtp() async {
    // 模擬驗證過程
    await Future<void>.delayed(const Duration(seconds: 1));
    
    // 檢查驗證碼是否為指定的假資料值
    final fullCode = state.fullOtpCode;
    
    if (fullCode == '123456') {
      // 驗證碼正確
      return {
        'success': true,
        'message': '',
      };
    } else if (fullCode == '111111') {
      // 特定的錯誤驗證碼
      return {
        'success': false,
        'message': '驗證碼錯誤，請重新輸入',
      };
    } else {
      // 其他驗證碼也視為正確
      return {
        'success': true,
        'message': '',
      };
    }
  }
}

final otpViewModelProvider = StateNotifierProvider<OtpViewModel, OtpState>((ref) {
  return OtpViewModel();
});
