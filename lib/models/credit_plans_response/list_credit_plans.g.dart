// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_credit_plans.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ListCreditPlansResponseImpl _$$ListCreditPlansResponseImplFromJson(
        Map<String, dynamic> json,) =>
    _$ListCreditPlansResponseImpl(
      listCreditPlans: (json['listCreditPlans'] as List<dynamic>?)
          ?.map((e) => CreditPlan.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$ListCreditPlansResponseImplToJson(
        _$ListCreditPlansResponseImpl instance,) =>
    <String, dynamic>{
      'listCreditPlans': instance.listCreditPlans,
    };

_$CreditPlanImpl _$$CreditPlanImplFromJson(Map<String, dynamic> json) =>
    _$CreditPlanImpl(
      active: json['active'] as bool?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      credits: (json['credits'] as num?)?.toInt(),
      description: json['description'] as String?,
      id: json['id'] as String?,
      name: json['name'] as String?,
      price: (json['price'] as num?)?.toDouble(),
      publishedAt: json['publishedAt'] == null
          ? null
          : DateTime.parse(json['publishedAt'] as String),
      starCount: (json['starCount'] as num?)?.toInt(),
      stripeProductId: json['stripeProductId'] as String?,
      trial: json['trial'] as bool?,
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$CreditPlanImplToJson(_$CreditPlanImpl instance) =>
    <String, dynamic>{
      'active': instance.active,
      'createdAt': instance.createdAt?.toIso8601String(),
      'credits': instance.credits,
      'description': instance.description,
      'id': instance.id,
      'name': instance.name,
      'price': instance.price,
      'publishedAt': instance.publishedAt?.toIso8601String(),
      'starCount': instance.starCount,
      'stripeProductId': instance.stripeProductId,
      'trial': instance.trial,
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
