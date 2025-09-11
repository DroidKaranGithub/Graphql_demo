// lib/models/set_default_payment_method.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'set_default_payment_method.freezed.dart';
part 'set_default_payment_method.g.dart';

@freezed
class   SetDefaultPaymentMethod with _$SetDefaultPaymentMethod {
  const factory SetDefaultPaymentMethod({
    String? message,
    bool? success,
    PaymentMethod? paymentMethod,
  }) = _SetDefaultPaymentMethod;

  factory SetDefaultPaymentMethod.fromJson(Map<String, dynamic> json) =>
      _$SetDefaultPaymentMethodFromJson(json);
}

@freezed
class PaymentMethod with _$PaymentMethod {
  const factory PaymentMethod({
    String? billingAddressCity,
    String? billingAddressCountry,
    String? billingAddressLine1,
    String? billingAddressLine2,
    String? billingAddressPostalCode,
    String? billingAddressState,
    String? billingEmail,
    String? billingName,
    String? billingPhone,
    String? cardBrand,
    String? cardCountry,
    int? cardExpMonth,
    int? cardExpYear,
    String? cardLast4,
    DateTime? createdAt,
    int? customerId,
    String? displayName,
    String? id,
    bool? isActive,
    bool? isDefault,
    String? stripePaymentMethodId,
    DateTime? updatedAt,
    String? userId,
  }) = _PaymentMethod;

  factory PaymentMethod.fromJson(Map<String, dynamic> json) =>
      _$PaymentMethodFromJson(json);
}
