import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/onboarding/onboarding_state.dart';
import 'package:flutter_avatar_connex/services/descope_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OnboardingViewModel extends StateNotifier<OnboardingState> {
  OnboardingViewModel(this._descopeService) : super(const OnboardingState());
  final DescopeService _descopeService;

  Future<void> startDescopeFlow(BuildContext context) async {
    await _descopeService.startFlow(context);
  }

  void acceptAndContinueClicked({required bool isClicked}) {
    debugPrint('Accept & Continue clicked $isClicked');
    state = state.copyWith(isAcceptAndContinueClicked: isClicked);
    debugPrint('Accept & Continue clicked ${state.isAcceptAndContinueClicked}');
  }
}

final onboardingViewModelProvider =
    StateNotifierProvider<OnboardingViewModel, OnboardingState>((ref) {
  final descopeService = ref.read(descopeServiceProvider);
  return OnboardingViewModel(descopeService);
});
