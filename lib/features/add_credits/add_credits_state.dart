import 'dart:ui';

import 'package:flutter_avatar_connex/models/credit_plans_response/list_credit_plans.dart';
import 'package:flutter_avatar_connex/models/initiate_add_payment_method_response/initiate_add_payment_method_response.dart';
import 'package:flutter_avatar_connex/models/list_payment_methods_response/list_payment_methods_response.dart';

class AddCreditsState {
  const AddCreditsState({
    this.selectedIndex = -1,
    this.isPaymentMethodPage = false,
    this.isConfirmed = false,
    this.dragPosition = 0.0,
    this.selectedPaymentCardIndex = -1,
    this.isLoading = false,
    this.isAddNewCardLoading = false,
    this.creditPlansResponse =
        const ListCreditPlansResponse(listCreditPlans: []),
    this.initiateAddPaymentMethodResponse,
    this.listPaymentMethodsResponse,
    this.creditPlan,
    this.paymentMethodId,
    this.tapPosition,
  });

  final int selectedIndex;
  final bool isPaymentMethodPage;
  final bool isConfirmed;
  final double dragPosition;
  final int selectedPaymentCardIndex;
  final ListCreditPlansResponse creditPlansResponse;
  final bool isLoading;
  final bool isAddNewCardLoading;
  final InitiateAddPaymentMethodResponse? initiateAddPaymentMethodResponse;
  final ListPaymentMethodsResponse? listPaymentMethodsResponse;
  final CreditPlan? creditPlan;
  final String? paymentMethodId;
  final Offset? tapPosition;

  AddCreditsState copyWith({
    int? selectedIndex,
    bool? isPaymentMethodPage,
    bool? isConfirmed,
    double? dragPosition,
    int? selectedPaymentCardIndex,
    ListCreditPlansResponse? creditPlansResponse,
    bool? isLoading,
    bool? isAddNewCardLoading,
    InitiateAddPaymentMethodResponse? initiateAddPaymentMethodResponse,
    ListPaymentMethodsResponse? listPaymentMethodsResponse,
    CreditPlan? creditPlan,
    String? paymentMethodId,
    Offset? tapPosition,
  }) {
    return AddCreditsState(
      selectedIndex: selectedIndex ?? this.selectedIndex,
      isPaymentMethodPage: isPaymentMethodPage ?? this.isPaymentMethodPage,
      isConfirmed: isConfirmed ?? this.isConfirmed,
      dragPosition: dragPosition ?? this.dragPosition,
      selectedPaymentCardIndex:
          selectedPaymentCardIndex ?? this.selectedPaymentCardIndex,
      creditPlansResponse: creditPlansResponse ?? this.creditPlansResponse,
      isLoading: isLoading ?? this.isLoading,
      initiateAddPaymentMethodResponse: initiateAddPaymentMethodResponse ??
          this.initiateAddPaymentMethodResponse,
      listPaymentMethodsResponse:
          listPaymentMethodsResponse ?? this.listPaymentMethodsResponse,
      creditPlan: creditPlan ?? this.creditPlan,
      paymentMethodId: paymentMethodId ?? this.paymentMethodId,
      isAddNewCardLoading: isAddNewCardLoading ?? this.isAddNewCardLoading,
      tapPosition: tapPosition ?? this.tapPosition,
    );
  }
}
