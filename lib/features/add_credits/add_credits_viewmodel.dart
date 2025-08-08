import 'dart:ui';

import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/add_credits/add_credits_state.dart';
import 'package:flutter_avatar_connex/models/credit_plans_response/list_credit_plans.dart';
import 'package:flutter_avatar_connex/services/graphql_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddCreditsViewModel extends StateNotifier<AddCreditsState> {
  AddCreditsViewModel(this._graphQLService) : super(const AddCreditsState());

  final GraphQLService _graphQLService;

  Future<void> init() async {
    await getCreditListPlans();
  }

  void changeIndex(int index) {
    state = state.copyWith(selectedIndex: index);
  }

  void changePage({required bool isChanged}) {
    state = state.copyWith(isPaymentMethodPage: isChanged);
  }

  void updateDrag(double dx, double maxDrag) {
    final newDrag = (state.dragPosition + dx).clamp(0.0, maxDrag);
    state = state.copyWith(dragPosition: newDrag);
  }

  void confirmDrag(double maxDrag, VoidCallback onConfirm) {
    if (state.dragPosition >= maxDrag * 0.9) {
      state = state.copyWith(
        dragPosition: maxDrag,
        isConfirmed: true,
      );
      onConfirm();
    } else {
      state = state.copyWith(
        dragPosition: 0,
        isConfirmed: false,
      );
    }
  }

  void changePaymentCardIndex(int index) {
    state = state.copyWith(selectedPaymentCardIndex: index);
  }

  Future<void> getCreditListPlans() async {
    state = state.copyWith(
      isLoading: true,
    );
    try {
      final response = await _graphQLService.getCreditsListPlans();
      final creditPlansResponse = ListCreditPlansResponse.fromJson(response);
      state = state.copyWith(
        creditPlansResponse: creditPlansResponse,
      );
    } catch (e) {
      AppLogger.error('Error fetching categories: $e');
    } finally {
      state = state.copyWith(
        isLoading: false,
      );
    }
  }
}

final addCreditsViewModelProvider =
    StateNotifierProvider<AddCreditsViewModel, AddCreditsState>((ref) {
  final graphQLService = ref.watch(graphqlServiceProvider);
  return AddCreditsViewModel(graphQLService)..init();
});
