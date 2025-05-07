class AddCreditsState {
  const AddCreditsState({
    this.selectedIndex = -1,
    this.isPaymentMethodPage = false,
    this.isConfirmed = false,
    this.dragPosition = 0.0,
    this.selectedPaymentCardIndex = -1,
  });

  final int selectedIndex;
  final bool isPaymentMethodPage;
  final bool isConfirmed;
  final double dragPosition;
  final int selectedPaymentCardIndex;

  AddCreditsState copyWith({
    int? selectedIndex,
    bool? isPaymentMethodPage,
    bool? isConfirmed,
    double? dragPosition,
    int? selectedPaymentCardIndex,
  }) {
    return AddCreditsState(
      selectedIndex: selectedIndex ?? this.selectedIndex,
      isPaymentMethodPage: isPaymentMethodPage ?? this.isPaymentMethodPage,
      isConfirmed: isConfirmed ?? this.isConfirmed,
      dragPosition: dragPosition ?? this.dragPosition,
      selectedPaymentCardIndex:
          selectedPaymentCardIndex ?? this.selectedPaymentCardIndex,
    );
  }
}
