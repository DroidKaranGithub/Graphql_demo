import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/welcome/welcome_state.dart';
import 'package:flutter_avatar_connex/services/descope_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class WelcomeViewModel extends StateNotifier<WelcomeState> {
  WelcomeViewModel(this._descopeService) : super(const WelcomeState()) {
    final user = _descopeService.currentUser;
    if (user != null) {
      state = state.copyWith(
        userName: user.name ?? '',
        userHandle: user.email ?? user.phone ?? '',
      );
    }
  }
  final DescopeService _descopeService;

  void continueToMainApp(BuildContext context) {
    context.push(RoutePath.mfaSelect);
  }

  void logout(BuildContext context) {
    _descopeService.logout(context);
  }
}

final welcomeViewModelProvider =
    StateNotifierProvider<WelcomeViewModel, WelcomeState>((ref) {
  final descopeService = ref.read(descopeServiceProvider);
  return WelcomeViewModel(descopeService);
});
