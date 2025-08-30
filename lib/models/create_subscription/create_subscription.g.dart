// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_subscription.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CreateSubscriptionImpl _$$CreateSubscriptionImplFromJson(
        Map<String, dynamic> json,) =>
    _$CreateSubscriptionImpl(
      message: json['message'] as String?,
      subscription: json['subscription'] == null
          ? null
          : Subscription.fromJson(json['subscription'] as Map<String, dynamic>),
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$$CreateSubscriptionImplToJson(
        _$CreateSubscriptionImpl instance,) =>
    <String, dynamic>{
      'message': instance.message,
      'subscription': instance.subscription,
      'success': instance.success,
    };

_$SubscriptionImpl _$$SubscriptionImplFromJson(Map<String, dynamic> json) =>
    _$SubscriptionImpl(
      autoRenew: json['autoRenew'] as bool?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
      id: json['id'] as String?,
      influencerSubPlanId: json['influencerSubPlanId'] as String?,
      isActive: json['isActive'] as bool?,
      remainingDays: (json['remainingDays'] as num?)?.toInt(),
      startDate: json['startDate'] == null
          ? null
          : DateTime.parse(json['startDate'] as String),
      stripeSubscriptionId: json['stripeSubscriptionId'] as String?,
      subscriberUserId: json['subscriberUserId'] as String?,
      subscriptionStatus: json['subscriptionStatus'] as String?,
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$SubscriptionImplToJson(_$SubscriptionImpl instance) =>
    <String, dynamic>{
      'autoRenew': instance.autoRenew,
      'createdAt': instance.createdAt?.toIso8601String(),
      'endDate': instance.endDate?.toIso8601String(),
      'id': instance.id,
      'influencerSubPlanId': instance.influencerSubPlanId,
      'isActive': instance.isActive,
      'remainingDays': instance.remainingDays,
      'startDate': instance.startDate?.toIso8601String(),
      'stripeSubscriptionId': instance.stripeSubscriptionId,
      'subscriberUserId': instance.subscriberUserId,
      'subscriptionStatus': instance.subscriptionStatus,
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
