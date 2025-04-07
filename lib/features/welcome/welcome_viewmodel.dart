import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/welcome/welcome_state.dart';
import 'package:flutter_avatar_connex/repositories/user/user_repository.dart';
import 'package:flutter_avatar_connex/repositories/user/user_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class WelcomeViewModel extends StateNotifier<WelcomeState> {
  final UserRepository _userRepository;
  
  WelcomeViewModel(this._userRepository) : super(const WelcomeState()) {
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    state = state.copyWith(isLoading: true);
    try {
      await Future<void>.delayed(const Duration(milliseconds: 500));
      
      final userProfile = _userRepository.userProfile;
      if (userProfile != null) {
        state = state.copyWith(
          userName: userProfile.name,
          userHandle: userProfile.loginId,
          isLoading: false,
        );
      } else {
        // Fallback to default values if user profile is not available
        state = state.copyWith(
          userName: 'Guest User',
          userHandle: 'Not logged in',
          isLoading: false,
        );
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  void continueToMainApp(BuildContext context) {
    context.push(RoutePath.mfaSelect);
  }
}

final welcomeViewModelProvider =
    StateNotifierProvider<WelcomeViewModel, WelcomeState>((ref) {
  final userRepository = ref.watch(userRepositoryProvider);
  return WelcomeViewModel(userRepository);
});
