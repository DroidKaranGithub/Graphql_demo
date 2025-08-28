import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_subscription.freezed.dart';
part 'create_subscription.g.dart';

@freezed
class CreateSubscription with _$CreateSubscription {
  const factory CreateSubscription({
    String? message,
    Subscription? subscription,
    bool? success,
  }) = _CreateSubscription;

  factory CreateSubscription.fromJson(Map<String, dynamic> json) =>
      _$CreateSubscriptionFromJson(json);
}

@freezed
class Subscription with _$Subscription {
  const factory Subscription({
    bool? autoRenew,
    DateTime? createdAt,
    DateTime? endDate,
    String? id,
    String? influencerSubPlanId,
    bool? isActive,
    int? remainingDays,
    DateTime? startDate,
    String? stripeSubscriptionId,
    String? subscriberUserId,
    String? subscriptionStatus,
    DateTime? updatedAt,
  }) = _Subscription;

  factory Subscription.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionFromJson(json);
}
