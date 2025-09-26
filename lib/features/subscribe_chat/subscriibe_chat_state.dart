import 'package:flutter_avatar_connex/models/get_influencer_subscription_plans/get_influencer_subscription_plans.dart';

class SubscribeChatState {
  const SubscribeChatState({
    this.isSubscribePage = false,
    this.isExpanded = false,
    this.isConfirmed = false,
    this.dragPosition = 0.0,
    this.isLoading = false,
    this.getInfluencerSubscriptionPlans,
    this.influencerSubscriptionPlan,
    this.stripePaymentMethodId,
    this.influencerSubPlanId,
  });

  final bool isSubscribePage;
  final bool isExpanded;
  final bool isConfirmed;
  final double dragPosition;
  final bool isLoading;
  final GetInfluencerSubscriptionPlans? getInfluencerSubscriptionPlans;
  final InfluencerSubscriptionPlan? influencerSubscriptionPlan;
  final String? stripePaymentMethodId;
  final String? influencerSubPlanId;

  SubscribeChatState copyWith({
    bool? isSubscribePage,
    bool? isExpanded,
    bool? isConfirmed,
    double? dragPosition,
    bool? isLoading,
    GetInfluencerSubscriptionPlans? getInfluencerSubscriptionPlans,
    InfluencerSubscriptionPlan? influencerSubscriptionPlan,
    String? stripePaymentMethodId,
    String? influencerSubPlanId,
  }) {
    return SubscribeChatState(
      isSubscribePage: isSubscribePage ?? this.isSubscribePage,
      isExpanded: isExpanded ?? this.isExpanded,
      isConfirmed: isConfirmed ?? this.isConfirmed,
      dragPosition: dragPosition ?? this.dragPosition,
      isLoading: isLoading ?? this.isLoading,
      getInfluencerSubscriptionPlans:
          getInfluencerSubscriptionPlans ?? this.getInfluencerSubscriptionPlans,
      influencerSubscriptionPlan:
          influencerSubscriptionPlan ?? this.influencerSubscriptionPlan,
      stripePaymentMethodId:
          stripePaymentMethodId ?? this.stripePaymentMethodId,
      influencerSubPlanId: influencerSubPlanId ?? this.influencerSubPlanId,
    );
  }
}
