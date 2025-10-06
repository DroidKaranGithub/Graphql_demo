import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_my_subscriptions.freezed.dart';
part 'get_my_subscriptions.g.dart';

@freezed
class GetMySubscriptions with _$GetMySubscriptions {
  const factory GetMySubscriptions({
    List<Subscription>? subscriptions,
  }) = _GetMySubscriptions;

  factory GetMySubscriptions.fromJson(Map<String, dynamic> json) =>
      _$GetMySubscriptionsFromJson(json);
}

@freezed
class Subscription with _$Subscription {
  const factory Subscription({
    String? displayName,
    double? planAmount,
    String? profileImage,
    String? stripeSubscriptionId,
    List<Transaction>? transactions,
    String? username,
  }) = _Subscription;

  factory Subscription.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionFromJson(json);
}

@freezed
class Transaction with _$Transaction {
  const factory Transaction({
    double? amount,
    String? brandName,
    String? maskedCardNumber,
    DateTime? transactionDate,
  }) = _Transaction;

  factory Transaction.fromJson(Map<String, dynamic> json) =>
      _$TransactionFromJson(json);
}
