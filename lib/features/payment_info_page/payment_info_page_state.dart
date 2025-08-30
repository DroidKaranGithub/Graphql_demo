class PaymentInfoPageState {
  const PaymentInfoPageState({
    this.isLoading = false,
  });

  final bool isLoading;

  PaymentInfoPageState copyWith({
    bool? isLoading,
  }) {
    return PaymentInfoPageState(
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
