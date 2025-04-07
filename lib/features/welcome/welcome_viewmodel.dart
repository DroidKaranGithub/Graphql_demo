import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/welcome/welcome_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class WelcomeViewModel extends StateNotifier<WelcomeState> {
  WelcomeViewModel() : super(const WelcomeState()) {
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    state = state.copyWith(isLoading: true);
    try {
      await Future<void>.delayed(const Duration(milliseconds: 500));
      state = state.copyWith(
        userName: 'Dave Jones',
        userHandle: '@DaveyJ',
        isLoading: false,
      );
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
  return WelcomeViewModel();
});
