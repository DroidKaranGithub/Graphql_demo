import 'package:flutter_avatar_connex/features/chat_experience_page/chat_experience_page_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatExperienceViewModel extends StateNotifier<ChatExperienceState> {
  ChatExperienceViewModel() : super(const ChatExperienceState());

  void changeIndex(int index) {
    state = state.copyWith(selectedIndex: index);
  }
}

final chatExperienceViewModelProvider =
    StateNotifierProvider<ChatExperienceViewModel, ChatExperienceState>((ref) {
  return ChatExperienceViewModel();
});
