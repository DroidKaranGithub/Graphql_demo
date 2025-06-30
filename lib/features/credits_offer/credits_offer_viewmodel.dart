import 'package:flutter_avatar_connex/features/credits_offer/credits_offer_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final creditsOfferViewModelProvider =
    StateNotifierProvider<CreditsOfferViewModel, CreditsOfferState>((ref) {
  return CreditsOfferViewModel();
});

class CreditsOfferViewModel extends StateNotifier<CreditsOfferState> {
  CreditsOfferViewModel() : super(CreditsOfferState());

  void acceptCredits() {
    state = state.copyWith(isLoading: true);
    
    // Simulate accepting credits
    Future.delayed(const Duration(milliseconds: 500), () {
      state = state.copyWith(
        isLoading: false,
        isAccepted: true,
      );
    });
  }

  void setCredits(int credits) {
    state = state.copyWith(credits: credits);
  }
}
