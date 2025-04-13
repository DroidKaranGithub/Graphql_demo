import 'package:flutter_avatar_connex/features/select_interests/select_interests_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SelectInterestsViewModel extends StateNotifier<SelectInterestsState> {
  SelectInterestsViewModel() : super(const SelectInterestsState());

  void toggleInterest(String interest) {
    final currentInterests = List<String>.from(state.selectedInterests);
    
    if (currentInterests.contains(interest)) {
      currentInterests.remove(interest);
    } else {
      currentInterests.add(interest);
    }
    
    state = state.copyWith(selectedInterests: currentInterests);
  }
  
  bool canContinue() {
    return state.selectedInterests.isNotEmpty;
  }
}

final selectInterestsViewModelProvider =
    StateNotifierProvider<SelectInterestsViewModel, SelectInterestsState>((ref) {
  return SelectInterestsViewModel();
});
