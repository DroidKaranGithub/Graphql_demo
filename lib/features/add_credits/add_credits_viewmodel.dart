import 'dart:ui';

import 'package:flutter_avatar_connex/features/add_credits/add_credits_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddCreditsViewModel extends StateNotifier<AddCreditsState> {
  AddCreditsViewModel() : super(const AddCreditsState());

  void changeIndex(int index) {
    state = state.copyWith(selectedIndex: index);
  }

  void changePage({required bool isChanged}) {
    state = state.copyWith(isPaymentMethodPage: isChanged);
  }

  void updateDrag(double dx, double maxDrag) {
    final newDrag = (state.dragPosition + dx).clamp(0.0, maxDrag);
    state = state.copyWith(dragPosition: newDrag);
  }

  void confirmDrag(double maxDrag, VoidCallback onConfirm) {
    if (state.dragPosition >= maxDrag * 0.9) {
      state = state.copyWith(
        dragPosition: maxDrag,
        isConfirmed: true,
      );
      onConfirm();
    } else {
      state = state.copyWith(
        dragPosition: 0,
        isConfirmed: false,
      );
    }
  }

  void changePaymentCardIndex(int index) {
    state = state.copyWith(selectedPaymentCardIndex: index);
  }
}

final addCreditsViewModelProvider =
    StateNotifierProvider<AddCreditsViewModel, AddCreditsState>((ref) {
  return AddCreditsViewModel();
});
