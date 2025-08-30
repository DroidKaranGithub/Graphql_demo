// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'credit_purchase.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CreditPurchaseResponseImpl _$$CreditPurchaseResponseImplFromJson(
        Map<String, dynamic> json,) =>
    _$CreditPurchaseResponseImpl(
      data: json['data'] == null
          ? null
          : CreditPurchaseData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$CreditPurchaseResponseImplToJson(
        _$CreditPurchaseResponseImpl instance,) =>
    <String, dynamic>{
      'data': instance.data,
    };

_$CreditPurchaseDataImpl _$$CreditPurchaseDataImplFromJson(
        Map<String, dynamic> json,) =>
    _$CreditPurchaseDataImpl(
      creditPurchase: json['creditPurchase'] == null
          ? null
          : CreditPurchase.fromJson(
              json['creditPurchase'] as Map<String, dynamic>,),
    );

Map<String, dynamic> _$$CreditPurchaseDataImplToJson(
        _$CreditPurchaseDataImpl instance,) =>
    <String, dynamic>{
      'creditPurchase': instance.creditPurchase,
    };

_$CreditPurchaseImpl _$$CreditPurchaseImplFromJson(Map<String, dynamic> json) =>
    _$CreditPurchaseImpl(
      status: json['status'] as String?,
      transactionId: _asString(json['transactionId']),
    );

Map<String, dynamic> _$$CreditPurchaseImplToJson(
        _$CreditPurchaseImpl instance,) =>
    <String, dynamic>{
      'status': instance.status,
      'transactionId': _idToJson(instance.transactionId),
    };
