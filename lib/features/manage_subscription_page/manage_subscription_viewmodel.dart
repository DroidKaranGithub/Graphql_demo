import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/manage_subscription_page/manage_subscription_state.dart';
import 'package:flutter_avatar_connex/router/app_router.dart';
import 'package:flutter_avatar_connex/services/graphql_finance_service.dart';
import 'package:flutter_avatar_connex/utils/error_alertdialog_box.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ManageSubscriptionViewModel
    extends StateNotifier<ManageSubscriptionState> {
  ManageSubscriptionViewModel(
    this._graphQlFinanceService,
  ) : super(const ManageSubscriptionState());

  final GraphQlFinanceService _graphQlFinanceService;

  Future<void> init() async {
    state = state.copyWith(
      isLoading: true,
    );
    await getMySubscriptions();
  }

  Future<void> getMySubscriptions() async {
    try {
      final response = await _graphQlFinanceService.getMySubscriptionsApiCall();
      AppLogger.info('ViewModel RESPONSE getMySubscriptions 1: $response');
      state = state.copyWith(
        subscriptionList: response.subscriptions,
      );
      AppLogger.info(
        'ViewModel RESPONSE getMySubscriptions 2: ${state.subscriptionList}',
      );
    } catch (e) {
      AppLogger.error('Error fetching MySubscriptionsList: $e');
      await showDialog<void>(
        context: navigatorKey.currentContext!,
        builder: (context) => ErrorAlertDialog(
          title: 'My Subscriptions',
          message: e.toString(),
        ),
      );
    } finally {
      state = state.copyWith(
        isLoading: false,
      );
    }
  }
}

final manageSubscriptionViewModelProvider =
    StateNotifierProvider<ManageSubscriptionViewModel, ManageSubscriptionState>(
        (ref) {
  final graphQlFinanceService = ref.watch(graphqlFinanceServiceProvider);
  return ManageSubscriptionViewModel(graphQlFinanceService)..init();
});
