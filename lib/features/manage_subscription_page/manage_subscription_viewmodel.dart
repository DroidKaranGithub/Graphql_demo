import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/manage_subscription_page/manage_subscription_state.dart';
import 'package:flutter_avatar_connex/router/app_router.dart';
import 'package:flutter_avatar_connex/services/graphql_finance_service.dart';
import 'package:flutter_avatar_connex/utils/error_alertdialog_box.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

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
    state = state.copyWith(isLoading: true);
    try {
      final result = await _graphQlFinanceService.getMySubscriptions();
      AppLogger.info(
          'Viewmodel getMySubscriptions: ${result?.getMySubscriptions?.subscriptions.length}',);
      state = state.copyWith(
        newSubscriptionList: result?.getMySubscriptions?.subscriptions ?? [],
      );
    } catch (e) {
      AppLogger.error('Error fetching subscriptions: $e');
      await showDialog<void>(
        context: navigatorKey.currentContext!,
        builder: (context) => ErrorAlertDialog(
          title: 'Subscriptions',
          message: e.toString(),
        ),
      );
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  // Future<void> getMySubscriptions() async {
  //   state = state.copyWith(
  //     isLoading: true,
  //   );
  //   try {
  //     final response = await _graphQlFinanceService.getMySubscriptionsApiCall();
  //     AppLogger.info('ViewModel RESPONSE getMySubscriptions 1: $response');
  //     state = state.copyWith(
  //       subscriptionList: response.subscriptions,
  //     );
  //     AppLogger.info(
  //       'ViewModel RESPONSE getMySubscriptions 2: ${state.subscriptionList}',
  //     );
  //   } catch (e) {
  //     AppLogger.error('Error fetching MySubscriptionsList: $e');
  //     await showDialog<void>(
  //       context: navigatorKey.currentContext!,
  //       builder: (context) => ErrorAlertDialog(
  //         title: 'My Subscriptions',
  //         message: e.toString(),
  //       ),
  //     );
  //   } finally {
  //     state = state.copyWith(
  //       isLoading: false,
  //     );
  //   }
  // }

  Future<void> cancelSubscription(
    BuildContext context,
    String subscriptionId,
  ) async {
    state = state.copyWith(isLoading: true);
    try {
      AppLogger.info(
        'VIEWMODEL subscriptionId $subscriptionId',
      );
      final response = await _graphQlFinanceService.cancelSubscriptionApiCall(
        subscriptionId,
      );
      AppLogger.info(
        'VIEWMODEL cancelSubscription ${response?.cancelSubscription.success}',
      );
      if (response?.cancelSubscription.success ?? false) {
        await getMySubscriptions();
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              behavior: SnackBarBehavior.floating,
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 2),
              content: Text(
                response?.cancelSubscription.message ??
                    'Subscription cancelled successfully',
              ),
            ),
          );
          context.pop();
        }
      } else {
        AppLogger.error('Update profile failed', 'Influencer Account');
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              behavior: SnackBarBehavior.floating,
              duration: Duration(seconds: 3),
              content: Text(
                'Cancel subscription request failed',
              ),
            ),
          );
        }
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
      AppLogger.error('Update Profile Image error', 'USER', e);
      rethrow;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }
}

final manageSubscriptionViewModelProvider = StateNotifierProvider.autoDispose<
    ManageSubscriptionViewModel, ManageSubscriptionState>((ref) {
  final graphQlFinanceService = ref.read(graphqlFinanceServiceProvider);
  return ManageSubscriptionViewModel(graphQlFinanceService);
});
