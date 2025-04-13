class CreditsOfferState {
  final int credits;
  final bool isLoading;
  final bool isAccepted;

  CreditsOfferState({
    this.credits = 500,
    this.isLoading = false,
    this.isAccepted = false,
  });

  CreditsOfferState copyWith({
    int? credits,
    bool? isLoading,
    bool? isAccepted,
  }) {
    return CreditsOfferState(
      credits: credits ?? this.credits,
      isLoading: isLoading ?? this.isLoading,
      isAccepted: isAccepted ?? this.isAccepted,
    );
  }
}
