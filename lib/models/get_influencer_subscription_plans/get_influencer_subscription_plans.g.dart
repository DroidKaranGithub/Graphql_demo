// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_influencer_subscription_plans.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetInfluencerSubscriptionPlansImpl
    _$$GetInfluencerSubscriptionPlansImplFromJson(Map<String, dynamic> json) =>
        _$GetInfluencerSubscriptionPlansImpl(
          data: json['data'] == null
              ? null
              : GetInfluencerSubscriptionPlansData.fromJson(
                  json['data'] as Map<String, dynamic>,),
        );

Map<String, dynamic> _$$GetInfluencerSubscriptionPlansImplToJson(
        _$GetInfluencerSubscriptionPlansImpl instance,) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
    };

_$GetInfluencerSubscriptionPlansDataImpl
    _$$GetInfluencerSubscriptionPlansDataImplFromJson(
            Map<String, dynamic> json,) =>
        _$GetInfluencerSubscriptionPlansDataImpl(
          getInfluencerSubscriptionPlans:
              (json['getInfluencerSubscriptionPlans'] as List<dynamic>?)
                  ?.map((e) => InfluencerSubscriptionPlan.fromJson(
                      e as Map<String, dynamic>,),)
                  .toList(),
        );

Map<String, dynamic> _$$GetInfluencerSubscriptionPlansDataImplToJson(
        _$GetInfluencerSubscriptionPlansDataImpl instance,) =>
    <String, dynamic>{
      'getInfluencerSubscriptionPlans': instance.getInfluencerSubscriptionPlans
          ?.map((e) => e.toJson())
          .toList(),
    };

_$InfluencerSubscriptionPlanImpl _$$InfluencerSubscriptionPlanImplFromJson(
        Map<String, dynamic> json,) =>
    _$InfluencerSubscriptionPlanImpl(
      active: json['active'] as bool?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      id: json['id'] as String?,
      influencerId: json['influencerId'] as String?,
      planAmount: _toDoubleN(json['planAmount']),
      planCurrency: json['planCurrency'] as String?,
      planFrequency: json['planFrequency'] as String?,
      planName: json['planName'] as String?,
      stripePriceId: json['stripePriceId'] as String?,
      subscriptionPlanId: (json['subscriptionPlanId'] as num?)?.toInt(),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$InfluencerSubscriptionPlanImplToJson(
        _$InfluencerSubscriptionPlanImpl instance,) =>
    <String, dynamic>{
      'active': instance.active,
      'createdAt': instance.createdAt?.toIso8601String(),
      'id': instance.id,
      'influencerId': instance.influencerId,
      'planAmount': _doubleToNumN(instance.planAmount),
      'planCurrency': instance.planCurrency,
      'planFrequency': instance.planFrequency,
      'planName': instance.planName,
      'stripePriceId': instance.stripePriceId,
      'subscriptionPlanId': instance.subscriptionPlanId,
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
