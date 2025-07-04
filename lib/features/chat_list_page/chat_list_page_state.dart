class ChatListState {
  const ChatListState({
    this.searchText = '',
    this.isSubmitted = false,
    this.isDateSearch = false,
  });
  final String searchText;
  final bool isSubmitted;
  final bool isDateSearch;

  ChatListState copyWith({
    String? searchText,
    bool? isSubmitted,
    bool? isDateSearch,
  }) {
    return ChatListState(
      searchText: searchText ?? this.searchText,
      isSubmitted: isSubmitted ?? this.isSubmitted,
      isDateSearch: isDateSearch ?? this.isDateSearch,
    );
  }
}
