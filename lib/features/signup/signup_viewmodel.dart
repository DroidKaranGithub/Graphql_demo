import 'package:flutter_avatar_connex/features/signup/signup_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SignupViewModel extends StateNotifier<SignupState> {
  SignupViewModel() : super(const SignupState());
}

final signupViewModelProvider =
    StateNotifierProvider<SignupViewModel, SignupState>((ref) {
  return SignupViewModel();
});
