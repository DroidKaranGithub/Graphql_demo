import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/terms/confirm_age_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final confirmAgeViewModelProvider =
    StateNotifierProvider<ConfirmAgeViewModel, ConfirmAgeState>((ref) {
  return ConfirmAgeViewModel();
});

class ConfirmAgeViewModel extends StateNotifier<ConfirmAgeState> {
  ConfirmAgeViewModel() : super(const ConfirmAgeState());

  void toggleAgeConfirmation() {
    state = state.copyWith(isAgeConfirmed: !state.isAgeConfirmed);
  }

  void acceptTerms(BuildContext context) {
    state = state.copyWith(isAgeConfirmed: true);
    context.go(RoutePath.termsOfUse);
  }

  void goBack(BuildContext context) {
    context.pop();
  }
}
