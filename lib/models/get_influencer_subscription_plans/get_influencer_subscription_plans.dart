import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_influencer_subscription_plans.freezed.dart';
part 'get_influencer_subscription_plans.g.dart';

@freezed
class GetInfluencerSubscriptionPlans with _$GetInfluencerSubscriptionPlans {
  const factory GetInfluencerSubscriptionPlans({
    GetInfluencerSubscriptionPlansData? data,
  }) = _GetInfluencerSubscriptionPlans;

  factory GetInfluencerSubscriptionPlans.fromJson(Map<String, dynamic> json) =>
      _$GetInfluencerSubscriptionPlansFromJson(json);
}

@freezed
class GetInfluencerSubscriptionPlansData
    with _$GetInfluencerSubscriptionPlansData {
  const factory GetInfluencerSubscriptionPlansData({
    List<InfluencerSubscriptionPlan>? getInfluencerSubscriptionPlans,
  }) = _GetInfluencerSubscriptionPlansData;

  factory GetInfluencerSubscriptionPlansData.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$GetInfluencerSubscriptionPlansDataFromJson(json);
}

@freezed
class InfluencerSubscriptionPlan with _$InfluencerSubscriptionPlan {
  const factory InfluencerSubscriptionPlan({
    bool? active,
    DateTime? createdAt,
    String? id,
    String? influencerId,

    // May come as 10 or 10.0 or string — keep nullable.
    double? planAmount,

    String? planCurrency,
    String? planFrequency,
    String? planName,
    String? stripePriceId,
    int? subscriptionPlanId,
    DateTime? updatedAt,
  }) = _InfluencerSubscriptionPlan;

  factory InfluencerSubscriptionPlan.fromJson(Map<String, dynamic> json) =>
      _$InfluencerSubscriptionPlanFromJson(json);
}

// ----- helpers -----
double? _toDoubleN(Object? v) {
  if (v == null) return null;
  if (v is num) return v.toDouble();
  return double.tryParse(v.toString());
}

num? _doubleToNumN(double? v) => v;
