import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/explore_page/explore_page_viewmodel.dart';
import 'package:flutter_avatar_connex/features/favorites_page/fan_favrite_viewmodel.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/subscriibe_chat_state.dart';
import 'package:flutter_avatar_connex/models/create_subscription/create_subscription.dart';
import 'package:flutter_avatar_connex/models/get_default_payment_method/get_default_payment_method.dart';
import 'package:flutter_avatar_connex/models/get_influencer_subscription_plans/get_influencer_subscription_plans.dart';
import 'package:flutter_avatar_connex/models/influencers_list_response/influencers_all_list_response.dart';
import 'package:flutter_avatar_connex/services/graphql_finance_service.dart';
import 'package:flutter_avatar_connex/services/graphql_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SubscribeChatViewModel extends StateNotifier<SubscribeChatState> {
  SubscribeChatViewModel(
    this._graphQLService,
    this._graphQLFinanceService,
    this._ref,
  ) : super(const SubscribeChatState());

  final GraphQLService _graphQLService;
  final GraphQlFinanceService _graphQLFinanceService;
  final Ref _ref;
  void changePage({required bool isChanged}) {
    state = state.copyWith(isSubscribePage: isChanged);
  }

  void updateDrag(double dx, double maxDrag) {
    final newDrag = (state.dragPosition + dx).clamp(0.0, maxDrag);
    state = state.copyWith(dragPosition: newDrag);
  }

  void confirmDrag(
    double maxDrag,
    VoidCallback onConfirm,
    BuildContext context,
  ) {
    if (state.dragPosition >= maxDrag * 0.9) {
      state = state.copyWith(
        dragPosition: maxDrag,
        isConfirmed: true,
      );
      onConfirm();
      createSubscriptionApiCall(context);
    } else {
      state = state.copyWith(
        dragPosition: 0,
        isConfirmed: false,
      );
    }
  }

  Future<void> fetchInfluencerSubscriptionPlans(
    BuildContext context,
    Influencer listData,
  ) async {
    state = state.copyWith(
      isLoading: true,
    );
    try {
      final response = await _graphQLFinanceService
          .getInfluencerSubscriptionPlans(listData.id ?? '');
      debugPrint('getInfluencerSubscriptionPlans Response: $response');
      final getInfluencerSubscriptionPlans =
          GetInfluencerSubscriptionPlans.fromJson(
        response,
      );
      state = state.copyWith(
        getInfluencerSubscriptionPlans: getInfluencerSubscriptionPlans,
        influencerSubscriptionPlan: getInfluencerSubscriptionPlans
            .data?.getInfluencerSubscriptionPlans?[0],
        influencerSubPlanId: getInfluencerSubscriptionPlans
            .data?.getInfluencerSubscriptionPlans?[0].id,
      );

      state = state.copyWith(
        isLoading: false,
      );
      if (!context.mounted) return;
      await getDefaultPaymentMethodApi(context, listData);
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(
            'Influencer has no subscription plans',
            style: size16W600(
              textColor: Colors.white,
            ),
          ),
          backgroundColor: ColorConst.appBgColor,
        ),
      );
      AppLogger.error('Error fetching initiatePaymentMethod: $e');
    } finally {
      state = state.copyWith(
        isLoading: false,
      );
    }
  }

  Future<void> getDefaultPaymentMethodApi(
    BuildContext context,
    Influencer listData,
  ) async {
    state = state.copyWith(
      isLoading: true,
    );
    try {
      final response = await _graphQLFinanceService.fetchDefaultPaymentMethod();

      final getDefaultPaymentMethod = GetDefaultPaymentMethod.fromJson(
        response['data']['getDefaultPaymentMethod'] as Map<String, dynamic>,
      );
      AppLogger.info(
        'Viewmodel fetching getDefaultPaymentMethod: $response',
      );
      state = state.copyWith(
        stripePaymentMethodId: getDefaultPaymentMethod.stripePaymentMethodId,
      );
      state = state.copyWith(
        isLoading: false,
      );
      if (!context.mounted) return;
      await context.push(
        RoutePath.subscribeChat,
        extra: listData,
      );
    } catch (e) {
      AppLogger.error('Error fetching getDefaultPaymentMethodApi: $e');
      if (e.toString().contains('Null')) {
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            content: Text(
              'Please add a payment method to proceed',
              style: size16W600(
                textColor: Colors.white,
              ),
            ),
            backgroundColor: ColorConst.appBgColor,
          ),
        );
        context.pop();
      }
    } finally {
      state = state.copyWith(
        isLoading: false,
      );
    }
  }

  Future<void> createSubscriptionApiCall(
    BuildContext context,
  ) async {
    state = state.copyWith(
      isLoading: true,
    );
    try {
      final response = await _graphQLFinanceService.createSubscriptionApiCall(
        state.influencerSubPlanId ?? '0',
        state.stripePaymentMethodId ?? '0',
      );
      final creatSubscription = CreateSubscription.fromJson(
        response['data']['createSubscription'] as Map<String, dynamic>,
      );

      state = state.copyWith(
        isLoading: false,
      );
      if (creatSubscription.success == false) {
        state = state.copyWith(
          dragPosition: 0,
          isConfirmed: false,
        );
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            content: Text(
              creatSubscription.message ??
                  'Something went wrong, please try again',
              style: size16W600(
                textColor: Colors.white,
              ),
            ),
            backgroundColor: ColorConst.appBgColor,
          ),
        );
      } else {
        state = state.copyWith(
          dragPosition: 0,
          isConfirmed: false,
        );
        if (!context.mounted) return;
        context.go(RoutePath.subscribeChatSuccess);
      }
      // await context.push(
      //   RoutePath.subscribeChat,
      //   extra: listData,
      // );
    } catch (e) {
      AppLogger.error('Error fetching createSubscriptionApiCall: $e');
    } finally {
      state = state.copyWith(
        isLoading: false,
      );
    }
  }

  Future<void> fanFavUnFavApiCall(
    BuildContext context,
    String influencerId, {
    required bool isLiked,
  }) async {
    try {
      final response = await _graphQLService.fanLikeUnLikeApiCall(
        isLiked: isLiked,
        influencerId,
      );
      debugPrint('fanFavUnFavApiCall Response: $response');
      // Manually update the payment methods list instead of refetching
      final current =
          _ref.read(explorePageViewModelProvider).selectedCategoryDisplayName ==
                  'ALL'
              ? _ref.read(explorePageViewModelProvider).popularListData
              : _ref
                  .read(explorePageViewModelProvider)
                  .influencersListResponse
                  ?.data
                  ?.getInfluencers;

      final updated = current
          ?.map(
            (inf) =>
                inf.id == influencerId ? inf.copyWith(isLiked: !isLiked) : inf,
          )
          .whereType<Influencer>() // drop nulls
          .toList();
      if (updated != null) {
        _ref.read(explorePageViewModelProvider.notifier).updateInfluencersList(
              updated,
              isDashboard: _ref
                      .read(explorePageViewModelProvider)
                      .selectedCategoryDisplayName ==
                  'ALL',
            );
        await _ref
            .read(fanFavriteViewModelProvider.notifier)
            .getFanFavouriteInfluencersApiCall();
      }

      if (!context.mounted) return;
    } catch (e) {
      AppLogger.error('Error fetching setDefaultPaymentMethod: $e');
    } finally {}
  }

  void isTextExpanded({required bool isExpanded}) {
    state = state.copyWith(isExpanded: isExpanded);
  }
}

final subscribeChatViewModelProvider =
    StateNotifierProvider<SubscribeChatViewModel, SubscribeChatState>((ref) {
  final graphQLService = ref.watch(graphqlServiceProvider);
  final graphQLFinanceService = ref.watch(graphqlFinanceServiceProvider);
  return SubscribeChatViewModel(
    graphQLService,
    graphQLFinanceService,
    ref,
  );
});
