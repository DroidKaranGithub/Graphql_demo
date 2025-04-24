import 'package:flutter_avatar_connex/features/signup_success/signup_success_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SignupSuccessViewModel extends StateNotifier<SignupSuccessState> {
  SignupSuccessViewModel() : super(const SignupSuccessState());
  
  // Since there's no repo dependency or additional functionality required,
  // this ViewModel has a minimal implementation
}

final signupSuccessViewModelProvider = 
    StateNotifierProvider<SignupSuccessViewModel, SignupSuccessState>((ref) {
  return SignupSuccessViewModel();
});
