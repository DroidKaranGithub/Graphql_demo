import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/chat_page/chat_page_state.dart';
import 'package:flutter_avatar_connex/features/creators_onboarding/welcome_dashboard/model/chat_message.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatPageViewmodel extends StateNotifier<ChatPageState> {
  ChatPageViewmodel() : super(const ChatPageState()) {
    chatFocusnode.addListener(_handleFocusChange);
  }

  final chatController = TextEditingController();
  final scrollController = ScrollController();
  final chatFocusnode = FocusNode();
  
  final controller1 = TextEditingController();
  final focusNode1 = FocusNode();

  void addMessage(String message, {required bool isSender}) {
    chatController.clear();
    final updatedList = [
      ...state.chatMessages,
      ChatMessage(message: message, isSender: isSender),
    ];
    state = state.copyWith(chatMessages: updatedList);
  }

  void _handleFocusChange() {
    state = state.copyWith(chatFieldFocus: chatFocusnode.hasFocus);
  }

  void updateChatFieldFocus({required bool isFocus}) {
    state = state.copyWith(chatFieldFocus: isFocus);
  }

  void isSuggestionClicked({required bool isClicked}) {
    state = state.copyWith(isSuggestionClick: isClicked);
  }
}

final chatPageViewModelProvider =
    StateNotifierProvider<ChatPageViewmodel, ChatPageState>((ref) {
  return ChatPageViewmodel();
});
