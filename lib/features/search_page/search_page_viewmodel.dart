import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/search_page/search_page_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SearchPageViewModel extends StateNotifier<SearchPageState> {
  SearchPageViewModel() : super(const SearchPageState()) {
    searchFocusNode.addListener(_handleFocusChange);
  }

  final FocusNode searchFocusNode = FocusNode();
  final TextEditingController searchController = TextEditingController();

  void _handleFocusChange() {
    state = state.copyWith(searchFieldFocus: searchFocusNode.hasFocus);
  }

  void updateSearchFieldFocus({required bool isFocused}) {
    state = state.copyWith(searchFieldFocus: isFocused);
  }

  void changeTopicIndex(int index) {
    state = state.copyWith(selectedTopicIndex: index);
  }

  void onSearchTextChanged() {
    state = state.copyWith(
      searchText: searchController.text,
      isSubmitted: false,
    );
  }

  void changePageIndex(int index) {
    state = state.copyWith(
      searchPageIndex: index,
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
    searchController.clear();
    searchFocusNode.unfocus();
    state = state.copyWith(searchText: '');
  }

  @override
  void dispose() {
    searchFocusNode
      ..removeListener(_handleFocusChange)
      ..dispose();
    searchController
      ..removeListener(onSearchTextChanged)
      ..dispose();
    super.dispose();
  }
}

final searchPageViewModelProvider =
    StateNotifierProvider<SearchPageViewModel, SearchPageState>((ref) {
  return SearchPageViewModel();
});
