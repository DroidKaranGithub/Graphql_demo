import 'package:flutter_avatar_connex/features/welcome/welcome_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class WelcomeViewModel extends StateNotifier<WelcomeState> {
  WelcomeViewModel() : super(const WelcomeState());
}

final welcomeViewModelProvider =
    StateNotifierProvider<WelcomeViewModel, WelcomeState>((ref) {
  return WelcomeViewModel();
});
