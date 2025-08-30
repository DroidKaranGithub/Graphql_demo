import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_default_payment_method.freezed.dart';
part 'get_default_payment_method.g.dart';

@freezed
class GetDefaultPaymentMethod with _$GetDefaultPaymentMethod {
  const factory GetDefaultPaymentMethod({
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
    DateTime? createdAt,   // ISO-8601 -> DateTime parsed automatically
    int? customerId,
    String? displayName,
    String? id,
    bool? isActive,
    bool? isDefault,
    String? stripePaymentMethodId,
    DateTime? updatedAt,   // ISO-8601 -> DateTime parsed automatically
    String? userId,
  }) = _GetDefaultPaymentMethod;

  factory GetDefaultPaymentMethod.fromJson(Map<String, dynamic> json) =>
      _$GetDefaultPaymentMethodFromJson(json);
}
