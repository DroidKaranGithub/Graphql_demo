import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/terms/terms_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final termsViewModelProvider =
    StateNotifierProvider<TermsViewModel, TermsState>((ref) {
  return TermsViewModel();
});

class TermsViewModel extends StateNotifier<TermsState> {
  TermsViewModel() : super(const TermsState());

  void toggleAgeConfirmation() {
    state = state.copyWith(isAgeConfirmed: !state.isAgeConfirmed);
  }

  void acceptTerms(BuildContext context) {
    state = state.copyWith(isTermsAccepted: true);
    context.go('/mfa-select');
  }

  void goBack(BuildContext context) {
    context.pop();
  }
}
