class SearchPageState {
  const SearchPageState({
    this.searchFieldFocus = false,
    this.selectedTopicIndex = -1,
    this.searchText = '',
    this.isSubmitted = false,
  });

  final bool searchFieldFocus;
  final int selectedTopicIndex;
  final String searchText;
  final bool isSubmitted;

  SearchPageState copyWith({
    bool? searchFieldFocus,
    int? selectedTopicIndex,
    String? searchText,
    bool? isSubmitted,
  }) {
    return SearchPageState(
      searchFieldFocus: searchFieldFocus ?? this.searchFieldFocus,
      selectedTopicIndex: selectedTopicIndex ?? this.selectedTopicIndex,
      searchText: searchText ?? this.searchText,
      isSubmitted: isSubmitted ?? this.isSubmitted,
    );
  }
}
