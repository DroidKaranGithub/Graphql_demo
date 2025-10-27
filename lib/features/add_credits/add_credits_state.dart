import 'dart:ui';

import 'package:flutter_avatar_connex/features/add_credits/graphql/queries/list_credits_plans_list.graphql.dart';
import 'package:flutter_avatar_connex/features/add_credits/graphql/queries/list_payment_methods_list.graphql.dart';

import 'package:flutter_avatar_connex/models/initiate_add_payment_method_response/initiate_add_payment_method_response.dart';

class AddCreditsState {
  const AddCreditsState({
    this.selectedIndex = -1,
    this.isPaymentMethodPage = false,
    this.isConfirmed = false,
    this.dragPosition = 0.0,
    this.selectedPaymentCardIndex = -1,
    this.isLoading = false,
    this.isCreditsLoading = false,
    this.isAddNewCardLoading = false,
    this.newCreditPlansResponse,
    this.initiateAddPaymentMethodResponse,
    this.newListPaymentMethodsResponse,
    this.newCreditPlan,
    this.paymentMethodId,
    this.tapPosition,
  });

  final int selectedIndex;
  final bool isPaymentMethodPage;
  final bool isConfirmed;
  final double dragPosition;
  final int selectedPaymentCardIndex;
  final List<Query$ListCreditPlans$listCreditPlans>? newCreditPlansResponse;
  final bool isLoading;
  final bool isCreditsLoading;
  final bool isAddNewCardLoading;
  final InitiateAddPaymentMethodResponse? initiateAddPaymentMethodResponse;
  final List<Query$ListPaymentMethods$listPaymentMethods>?
      newListPaymentMethodsResponse;

  final Query$ListCreditPlans$listCreditPlans? newCreditPlan;
  final String? paymentMethodId;
  final Offset? tapPosition;

  AddCreditsState copyWith({
    int? selectedIndex,
    bool? isPaymentMethodPage,
    bool? isConfirmed,
    double? dragPosition,
    int? selectedPaymentCardIndex,
    List<Query$ListCreditPlans$listCreditPlans>? newCreditPlansResponse,
    bool? isLoading,
    bool? isCreditsLoading,
    bool? isAddNewCardLoading,
    InitiateAddPaymentMethodResponse? initiateAddPaymentMethodResponse,
    List<Query$ListPaymentMethods$listPaymentMethods>?
        newListPaymentMethodsResponse,
    Query$ListCreditPlans$listCreditPlans? newCreditPlan,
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
      newCreditPlansResponse:
          newCreditPlansResponse ?? this.newCreditPlansResponse,
      isLoading: isLoading ?? this.isLoading,
      isCreditsLoading: isCreditsLoading ?? this.isCreditsLoading,
      initiateAddPaymentMethodResponse: initiateAddPaymentMethodResponse ??
          this.initiateAddPaymentMethodResponse,
      newCreditPlan: newCreditPlan ?? this.newCreditPlan,
      paymentMethodId: paymentMethodId ?? this.paymentMethodId,
      isAddNewCardLoading: isAddNewCardLoading ?? this.isAddNewCardLoading,
      tapPosition: tapPosition ?? this.tapPosition,
      newListPaymentMethodsResponse:
          newListPaymentMethodsResponse ?? this.newListPaymentMethodsResponse,
    );
  }
}
