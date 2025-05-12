class SearchPageState {
  const SearchPageState({
    this.searchFieldFocus = false,
    this.selectedTopicIndex = -1,
    this.searchText = '',
    this.isSubmitted = false,
    this.searchPageIndex = 0,
  });

  final bool searchFieldFocus;
  final int selectedTopicIndex;
  final String searchText;
  final bool isSubmitted;
  final int searchPageIndex;

  SearchPageState copyWith({
    bool? searchFieldFocus,
    int? selectedTopicIndex,
    String? searchText,
    bool? isSubmitted,
    int? searchPageIndex,
  }) {
    return SearchPageState(
      searchFieldFocus: searchFieldFocus ?? this.searchFieldFocus,
      selectedTopicIndex: selectedTopicIndex ?? this.selectedTopicIndex,
      searchText: searchText ?? this.searchText,
      isSubmitted: isSubmitted ?? this.isSubmitted,
      searchPageIndex: searchPageIndex ?? this.searchPageIndex,
    );
  }
}
