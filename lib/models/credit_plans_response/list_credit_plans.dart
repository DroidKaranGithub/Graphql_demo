import 'package:freezed_annotation/freezed_annotation.dart';
part 'list_credit_plans.freezed.dart';
part 'list_credit_plans.g.dart';

@freezed
class ListCreditPlansResponse with _$ListCreditPlansResponse {
  const factory ListCreditPlansResponse({
     List<CreditPlan>? listCreditPlans,
  }) = _ListCreditPlansResponse;

  factory ListCreditPlansResponse.fromJson(Map<String, dynamic> json) =>
      _$ListCreditPlansResponseFromJson(json);
}

@freezed
class CreditPlan with _$CreditPlan {
  const factory CreditPlan({
     bool? active,
     DateTime? createdAt,
     int? credits,
     String? description,
     String? id,
     String? name,
     double? price,
     DateTime? publishedAt,
     int? starCount,
     String? stripeProductId,
     bool? trial,
     DateTime? updatedAt,
  }) = _CreditPlan;

  factory CreditPlan.fromJson(Map<String, dynamic> json) =>
      _$CreditPlanFromJson(json);
}
