// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_payment_methods_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ListPaymentMethodsResponseImpl _$$ListPaymentMethodsResponseImplFromJson(
        Map<String, dynamic> json,) =>
    _$ListPaymentMethodsResponseImpl(
      data:
          ListPaymentMethodsData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ListPaymentMethodsResponseImplToJson(
        _$ListPaymentMethodsResponseImpl instance,) =>
    <String, dynamic>{
      'data': instance.data,
    };

_$ListPaymentMethodsDataImpl _$$ListPaymentMethodsDataImplFromJson(
        Map<String, dynamic> json,) =>
    _$ListPaymentMethodsDataImpl(
      listPaymentMethods: (json['listPaymentMethods'] as List<dynamic>)
          .map((e) => PaymentMethod.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$ListPaymentMethodsDataImplToJson(
        _$ListPaymentMethodsDataImpl instance,) =>
    <String, dynamic>{
      'listPaymentMethods': instance.listPaymentMethods,
    };

_$PaymentMethodImpl _$$PaymentMethodImplFromJson(Map<String, dynamic> json) =>
    _$PaymentMethodImpl(
      billingAddressCity: json['billingAddressCity'] as String?,
      billingAddressCountry: json['billingAddressCountry'] as String?,
      billingAddressLine1: json['billingAddressLine1'] as String?,
      billingAddressLine2: json['billingAddressLine2'] as String?,
      billingAddressPostalCode: json['billingAddressPostalCode'] as String?,
      billingAddressState: json['billingAddressState'] as String?,
      billingEmail: json['billingEmail'] as String?,
      billingName: json['billingName'] as String?,
      billingPhone: json['billingPhone'] as String?,
      cardBrand: json['cardBrand'] as String?,
      cardCountry: json['cardCountry'] as String?,
      cardExpMonth: (json['cardExpMonth'] as num?)?.toInt(),
      cardExpYear: (json['cardExpYear'] as num?)?.toInt(),
      cardLast4: json['cardLast4'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      customerId: (json['customerId'] as num?)?.toInt(),
      displayName: json['displayName'] as String?,
      id: json['id'] as String?,
      isActive: json['isActive'] as bool?,
      isDefault: json['isDefault'] as bool?,
      stripePaymentMethodId: json['stripePaymentMethodId'] as String?,
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      userId: json['userId'] as String?,
    );

Map<String, dynamic> _$$PaymentMethodImplToJson(_$PaymentMethodImpl instance) =>
    <String, dynamic>{
      'billingAddressCity': instance.billingAddressCity,
      'billingAddressCountry': instance.billingAddressCountry,
      'billingAddressLine1': instance.billingAddressLine1,
      'billingAddressLine2': instance.billingAddressLine2,
      'billingAddressPostalCode': instance.billingAddressPostalCode,
      'billingAddressState': instance.billingAddressState,
      'billingEmail': instance.billingEmail,
      'billingName': instance.billingName,
      'billingPhone': instance.billingPhone,
      'cardBrand': instance.cardBrand,
      'cardCountry': instance.cardCountry,
      'cardExpMonth': instance.cardExpMonth,
      'cardExpYear': instance.cardExpYear,
      'cardLast4': instance.cardLast4,
      'createdAt': instance.createdAt?.toIso8601String(),
      'customerId': instance.customerId,
      'displayName': instance.displayName,
      'id': instance.id,
      'isActive': instance.isActive,
      'isDefault': instance.isDefault,
      'stripePaymentMethodId': instance.stripePaymentMethodId,
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'userId': instance.userId,
    };
