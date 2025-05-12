import 'dart:ui';
import 'package:flutter_avatar_connex/features/subscribe_chat/subscriibe_chat_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SubscribeChatViewModel extends StateNotifier<SubscribeChatState> {
  SubscribeChatViewModel() : super(const SubscribeChatState());

  void changePage({required bool isChanged}) {
    state = state.copyWith(isSubscribePage: isChanged);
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
}

final subscribeChatViewModelProvider =
    StateNotifierProvider<SubscribeChatViewModel, SubscribeChatState>((ref) {
  return SubscribeChatViewModel();
});
