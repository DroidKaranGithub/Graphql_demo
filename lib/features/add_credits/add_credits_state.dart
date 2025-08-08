import 'package:flutter_avatar_connex/models/credit_plans_response/list_credit_plans.dart';

class AddCreditsState {
  const AddCreditsState({
    this.selectedIndex = -1,
    this.isPaymentMethodPage = false,
    this.isConfirmed = false,
    this.dragPosition = 0.0,
    this.selectedPaymentCardIndex = -1,
    this.isLoading = false,
    this.creditPlansResponse =
        const ListCreditPlansResponse(listCreditPlans: []),
  });

  final int selectedIndex;
  final bool isPaymentMethodPage;
  final bool isConfirmed;
  final double dragPosition;
  final int selectedPaymentCardIndex;
  final ListCreditPlansResponse creditPlansResponse;
  final bool isLoading;

  AddCreditsState copyWith({
    int? selectedIndex,
    bool? isPaymentMethodPage,
    bool? isConfirmed,
    double? dragPosition,
    int? selectedPaymentCardIndex,
    ListCreditPlansResponse? creditPlansResponse,
    bool? isLoading,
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
    );
  }
}
