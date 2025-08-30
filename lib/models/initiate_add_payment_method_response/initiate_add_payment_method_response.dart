import 'package:freezed_annotation/freezed_annotation.dart';

part 'initiate_add_payment_method_response.freezed.dart';
part 'initiate_add_payment_method_response.g.dart';

@freezed
class InitiateAddPaymentMethodResponse with _$InitiateAddPaymentMethodResponse {
  const factory InitiateAddPaymentMethodResponse({
    InitiateAddPaymentMethod? initiateAddPaymentMethod,
  }) = _InitiateAddPaymentMethodResponse;

  factory InitiateAddPaymentMethodResponse.fromJson(
          Map<String, dynamic> json,) =>
      _$InitiateAddPaymentMethodResponseFromJson(json);
}

@freezed
class InitiateAddPaymentMethod with _$InitiateAddPaymentMethod {
  const factory InitiateAddPaymentMethod({
    String? clientSecret,
    Customer? customer,
    String? message,
    bool? success,
  }) = _InitiateAddPaymentMethod;

  factory InitiateAddPaymentMethod.fromJson(Map<String, dynamic> json) =>
      _$InitiateAddPaymentMethodFromJson(json);
}

@freezed
class Customer with _$Customer {
  const factory Customer({
    String? id,
    String? stripeCustomerId,
    String? userId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Customer;

  factory Customer.fromJson(Map<String, dynamic> json) =>
      _$CustomerFromJson(json);
}
