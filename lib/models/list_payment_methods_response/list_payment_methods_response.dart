import 'package:freezed_annotation/freezed_annotation.dart';

part 'list_payment_methods_response.freezed.dart';
part 'list_payment_methods_response.g.dart';

@freezed
class ListPaymentMethodsResponse with _$ListPaymentMethodsResponse {
  const factory ListPaymentMethodsResponse({
    required ListPaymentMethodsData data,
  }) = _ListPaymentMethodsResponse;

  factory ListPaymentMethodsResponse.fromJson(Map<String, dynamic> json) =>
      _$ListPaymentMethodsResponseFromJson(json);
}

@freezed
class ListPaymentMethodsData with _$ListPaymentMethodsData {
  const factory ListPaymentMethodsData({
    required List<PaymentMethod> listPaymentMethods,
  }) = _ListPaymentMethodsData;

  factory ListPaymentMethodsData.fromJson(Map<String, dynamic> json) =>
      _$ListPaymentMethodsDataFromJson(json);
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
