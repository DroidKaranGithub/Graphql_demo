class ChatListState {
  const ChatListState({
    this.searchText = '',
    this.isSubmitted = false,
  });
  final String searchText;
  final bool isSubmitted;

  ChatListState copyWith({
    String? searchText,
    bool? isSubmitted,
  }) {
    return ChatListState(
      searchText: searchText ?? this.searchText,
      isSubmitted: isSubmitted ?? this.isSubmitted,
    );
  }
}
