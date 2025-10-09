// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_my_subscriptions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetMySubscriptionsImpl _$$GetMySubscriptionsImplFromJson(
        Map<String, dynamic> json,) =>
    _$GetMySubscriptionsImpl(
      subscriptions: (json['subscriptions'] as List<dynamic>?)
          ?.map((e) => Subscription.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$GetMySubscriptionsImplToJson(
        _$GetMySubscriptionsImpl instance,) =>
    <String, dynamic>{
      'subscriptions': instance.subscriptions,
    };

_$SubscriptionImpl _$$SubscriptionImplFromJson(Map<String, dynamic> json) =>
    _$SubscriptionImpl(
      displayName: json['displayName'] as String?,
      planAmount: (json['planAmount'] as num?)?.toDouble(),
      profileImage: json['profileImage'] as String?,
      stripeSubscriptionId: json['stripeSubscriptionId'] as String?,
      transactions: (json['transactions'] as List<dynamic>?)
          ?.map((e) => Transaction.fromJson(e as Map<String, dynamic>))
          .toList(),
      username: json['username'] as String?,
    );

Map<String, dynamic> _$$SubscriptionImplToJson(_$SubscriptionImpl instance) =>
    <String, dynamic>{
      'displayName': instance.displayName,
      'planAmount': instance.planAmount,
      'profileImage': instance.profileImage,
      'stripeSubscriptionId': instance.stripeSubscriptionId,
      'transactions': instance.transactions,
      'username': instance.username,
    };

_$TransactionImpl _$$TransactionImplFromJson(Map<String, dynamic> json) =>
    _$TransactionImpl(
      amount: (json['amount'] as num?)?.toDouble(),
      brandName: json['brandName'] as String?,
      maskedCardNumber: json['maskedCardNumber'] as String?,
      transactionDate: json['transactionDate'] == null
          ? null
          : DateTime.parse(json['transactionDate'] as String),
    );

Map<String, dynamic> _$$TransactionImplToJson(_$TransactionImpl instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'brandName': instance.brandName,
      'maskedCardNumber': instance.maskedCardNumber,
      'transactionDate': instance.transactionDate?.toIso8601String(),
    };
