import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/chat_list_page/chat_list_page_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatListViewModel extends StateNotifier<ChatListState> {
  ChatListViewModel() : super(const ChatListState());

  final FocusNode searchFocusNode = FocusNode();
  final TextEditingController searchChatController = TextEditingController();

  void onSearchTextChanged() {
    state = state.copyWith(
      searchText: searchChatController.text,
      isSubmitted: false,
    );
  }

  void submitSearch({required bool isSubmitted}) {
    state = state.copyWith(isSubmitted: isSubmitted);
    if (state.isSubmitted) {
      searchFocusNode.unfocus();
    } else {
      searchFocusNode.hasFocus;
    }
  }

  void clearSearchFocus() {
    searchChatController.clear();
    searchFocusNode.unfocus();
    state = state.copyWith(searchText: '');
  }

  @override
  void dispose() {
    searchFocusNode.dispose();
    searchChatController
      ..removeListener(onSearchTextChanged)
      ..dispose();
    super.dispose();
  }
}

final chateViewModelProvider =
    StateNotifierProvider<ChatListViewModel, ChatListState>((ref) {
  return ChatListViewModel();
});
