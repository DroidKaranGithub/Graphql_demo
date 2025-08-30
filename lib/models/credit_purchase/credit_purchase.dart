import 'package:freezed_annotation/freezed_annotation.dart';

part 'credit_purchase.freezed.dart';
part 'credit_purchase.g.dart';

@freezed
class CreditPurchaseResponse with _$CreditPurchaseResponse {
  const factory CreditPurchaseResponse({
    CreditPurchaseData? data,
  }) = _CreditPurchaseResponse;

  factory CreditPurchaseResponse.fromJson(Map<String, dynamic> json) =>
      _$CreditPurchaseResponseFromJson(json);
}

@freezed
class CreditPurchaseData with _$CreditPurchaseData {
  const factory CreditPurchaseData({
    CreditPurchase? creditPurchase,
  }) = _CreditPurchaseData;

  factory CreditPurchaseData.fromJson(Map<String, dynamic> json) =>
      _$CreditPurchaseDataFromJson(json);
}

@freezed
class CreditPurchase with _$CreditPurchase {
  const factory CreditPurchase({
    String? status,
    // Accepts numeric or string id; always exposed as String
    String? transactionId,
  }) = _CreditPurchase;

  factory CreditPurchase.fromJson(Map<String, dynamic> json) =>
      _$CreditPurchaseFromJson(json);
}

// Helpers
String? _asString(dynamic v) => v?.toString();
dynamic _idToJson(String? v) => v;
