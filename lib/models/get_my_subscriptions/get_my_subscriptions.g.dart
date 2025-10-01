// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_my_subscriptions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetMySubscriptionsImpl _$$GetMySubscriptionsImplFromJson(
        Map<String, dynamic> json) =>
    _$GetMySubscriptionsImpl(
      subscriptions: (json['subscriptions'] as List<dynamic>?)
          ?.map((e) => Subscription.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$GetMySubscriptionsImplToJson(
        _$GetMySubscriptionsImpl instance) =>
    <String, dynamic>{
      'subscriptions': instance.subscriptions,
    };

_$SubscriptionImpl _$$SubscriptionImplFromJson(Map<String, dynamic> json) =>
    _$SubscriptionImpl(
      stripeSubscriptionId: json['stripeSubscriptionId'] as String?,
      planAmount: (json['planAmount'] as num?)?.toDouble(),
      transactions: (json['transactions'] as List<dynamic>?)
          ?.map((e) => Transaction.fromJson(e as Map<String, dynamic>))
          .toList(),
      displayName: json['displayName'] as String?,
      profileImage: json['profileImage'] as String?,
      username: json['username'] as String?,
    );

Map<String, dynamic> _$$SubscriptionImplToJson(_$SubscriptionImpl instance) =>
    <String, dynamic>{
      'stripeSubscriptionId': instance.stripeSubscriptionId,
      'planAmount': instance.planAmount,
      'transactions': instance.transactions,
      'displayName': instance.displayName,
      'profileImage': instance.profileImage,
      'username': instance.username,
    };

_$TransactionImpl _$$TransactionImplFromJson(Map<String, dynamic> json) =>
    _$TransactionImpl(
      amount: (json['amount'] as num?)?.toDouble(),
      maskedCardNumber: json['maskedCardNumber'] as String?,
      transactionDate: json['transactionDate'] == null
          ? null
          : DateTime.parse(json['transactionDate'] as String),
    );

Map<String, dynamic> _$$TransactionImplToJson(_$TransactionImpl instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'maskedCardNumber': instance.maskedCardNumber,
      'transactionDate': instance.transactionDate?.toIso8601String(),
    };
