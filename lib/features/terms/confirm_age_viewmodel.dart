import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/terms/confirm_age_state.dart';
import 'package:flutter_avatar_connex/services/descope_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final confirmAgeViewModelProvider =
    StateNotifierProvider<ConfirmAgeViewModel, ConfirmAgeState>((ref) {
  final descopeService = ref.read(descopeServiceProvider);
  return ConfirmAgeViewModel(descopeService);
});

class ConfirmAgeViewModel extends StateNotifier<ConfirmAgeState> {
  ConfirmAgeViewModel(this._descopeService) : super(const ConfirmAgeState());
  final DescopeService _descopeService;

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

  Future<void> startDescopeFlow(BuildContext context) async {
    await _descopeService.startFlow(context);
  }
}
