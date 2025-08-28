// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'initiate_add_payment_method_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InitiateAddPaymentMethodResponseImpl
    _$$InitiateAddPaymentMethodResponseImplFromJson(
            Map<String, dynamic> json,) =>
        _$InitiateAddPaymentMethodResponseImpl(
          initiateAddPaymentMethod: json['initiateAddPaymentMethod'] == null
              ? null
              : InitiateAddPaymentMethod.fromJson(
                  json['initiateAddPaymentMethod'] as Map<String, dynamic>,),
        );

Map<String, dynamic> _$$InitiateAddPaymentMethodResponseImplToJson(
        _$InitiateAddPaymentMethodResponseImpl instance,) =>
    <String, dynamic>{
      'initiateAddPaymentMethod': instance.initiateAddPaymentMethod,
    };

_$InitiateAddPaymentMethodImpl _$$InitiateAddPaymentMethodImplFromJson(
        Map<String, dynamic> json,) =>
    _$InitiateAddPaymentMethodImpl(
      clientSecret: json['clientSecret'] as String?,
      customer: json['customer'] == null
          ? null
          : Customer.fromJson(json['customer'] as Map<String, dynamic>),
      message: json['message'] as String?,
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$$InitiateAddPaymentMethodImplToJson(
        _$InitiateAddPaymentMethodImpl instance,) =>
    <String, dynamic>{
      'clientSecret': instance.clientSecret,
      'customer': instance.customer,
      'message': instance.message,
      'success': instance.success,
    };

_$CustomerImpl _$$CustomerImplFromJson(Map<String, dynamic> json) =>
    _$CustomerImpl(
      id: json['id'] as String?,
      stripeCustomerId: json['stripeCustomerId'] as String?,
      userId: json['userId'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$CustomerImplToJson(_$CustomerImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'stripeCustomerId': instance.stripeCustomerId,
      'userId': instance.userId,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
