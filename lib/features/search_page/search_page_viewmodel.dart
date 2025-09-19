import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/search_page/search_page_state.dart';
import 'package:flutter_avatar_connex/services/graphql_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SearchPageViewModel extends StateNotifier<SearchPageState> {
  SearchPageViewModel(
    this._graphQLService,
  ) : super(const SearchPageState()) {
    searchFocusNode.addListener(_handleFocusChange);
  }

  final GraphQLService _graphQLService;
  final FocusNode searchFocusNode = FocusNode();
  final TextEditingController searchController = TextEditingController();

  Future<void> init() async {
    await fetchPopularInfluencersAndStore();
  }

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

  // Future<void> initPopularInfluencers({List<String>? categories}) async {
  //   await fetchPopularInfluencersAndStore(
  //     page: 1,
  //     limit: 20,
  //     categories: categories,
  //     forceRefresh: true,
  //   );
  // }

  Future<void> fetchPopularInfluencersAndStore({
    int page = 1,
    int limit = 20,
    bool forceRefresh = false,
  }) async {
    final hasData = state.popularInfluencersListResponse?.data
            ?.popularInfluencers?.influencers?.isNotEmpty ??
        false;
    if (hasData && !forceRefresh) return;

    state = state.copyWith(
      isPopularLoading: true,
    );

    try {
      final res = await _graphQLService.fetchPopularInfluencers(
        page: page,
        limit: limit,
        categories: state.selectedCategoryName,
      );

      final pagination = res.data?.popularInfluencers?.pagination;

      state = state.copyWith(
        isPopularLoading: false,
        popularInfluencersListResponse: res,
        popularPagination: pagination,
      );
    } catch (e, st) {
      AppLogger.error('fetchPopularInfluencersAndStore error: $e\n$st');
      state = state.copyWith(
        isPopularLoading: false,
        popularError: e.toString(),
      );
    }
  }

  void changeCategoryIndex(
    int index,
    String selectedCategory,
    String selectedCategoryName,
  ) {
    debugPrint('SELECTED CAT -> $selectedCategory');

    state = state.copyWith(
      popularList: state.popularList,
      selectedCategoryIndex: index,
      selectedCategoryName: selectedCategory,
      selectedCategoryDisplayName: selectedCategoryName,
    );

    fetchPopularInfluencersAndStore();
  }
}

final searchPageViewModelProvider =
    StateNotifierProvider<SearchPageViewModel, SearchPageState>((ref) {
  final graphQLService = ref.watch(graphqlServiceProvider);
  return SearchPageViewModel(graphQLService)..init();
});
