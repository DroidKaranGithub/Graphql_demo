import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/dashboard/graphql/queries/login_user_data.graphql.dart';
import 'package:flutter_avatar_connex/features/search_page/search_page_state.dart';
import 'package:flutter_avatar_connex/models/influencers_list_response/influencers_all_list_response.dart'
    hide Interest;
import 'package:flutter_avatar_connex/services/graphql_service.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SearchPageViewModel extends StateNotifier<SearchPageState> {
  SearchPageViewModel(
    this._graphQLService,
    this._secureTokenStorage,
  ) : super(const SearchPageState()) {
    searchFocusNode.addListener(_handleFocusChange);
  }

  final GraphQLService _graphQLService;
  final SecureTokenStorageService _secureTokenStorage;
  final FocusNode searchFocusNode = FocusNode();
  final TextEditingController searchController = TextEditingController();
  Query$Me$me? loginUserData;
  Future<void> init() async {
    state = state.copyWith(
      isCategoryListLoading: true,
      isPopularLoading: true,
    );
    await Future<void>.delayed(const Duration(milliseconds: 800), () async {
      await Future.microtask(() async {
        loginUserData = await _secureTokenStorage.getUserData();
        await getCategories();
        await fetchPopularInfluencersAndStore();
        // geetInfluencers(),
      });
    });
  }

  Future<void> getCategories() async {
    try {
      await _graphQLService.getCategoryList();
      //    const allCategory = Interest(
      //   id: '0',
      //   name: 'ALL',
      //   description: 'All categories',
      //   active: true,
      //   displayName: 'ALL',
      // );

      // const favoritesCategory = Interest(
      //   id: '1', // pick an id that won't collide with backend ids
      //   name: 'My Favorites',
      //   description: 'My Favorites',
      //   active: true,
      //   displayName: 'My Favorites',
      // );
      // final updatedList = [
      //     allCategory,
      //     favoritesCategory,
      //     ...?response.getCategories,
      //   ];
      await getUpdateCatList();
    } catch (e) {
      AppLogger.error('Error fetching categories: $e');
    } finally {
      state = state.copyWith(
        isCategoryListLoading: false,
      );
    }
  }

  Future<void> getUpdateCatList() async {
    // Add a dummy "ALL" category at the beginning
    final allCategory = Query$Me$me$interests(
      id: '0',
      name: 'ALL',
      description: 'All categories',
      active: true,
      displayName: 'ALL',
    );

    // const favoritesCategory = Interest(
    //   id: '1', // pick an id that won't collide with backend ids
    //   name: 'My Favorites',
    //   description: 'My Favorites',
    //   active: true,
    //   displayName: 'My Favorites',
    // );
    debugPrint('LOGIN USER DATA -> $loginUserData');
    debugPrint(
      'LOGIN USER DATA length-> ${loginUserData!.interests!.length}',
    );
    if (loginUserData != null &&
        (loginUserData!.interests != null &&
            loginUserData!.interests!.isNotEmpty)) {
      final updatedList = [
        allCategory,
        // favoritesCategory,
        ...?loginUserData!.interests,
      ];
      state = state.copyWith(
        filterCategoryList: updatedList,
      );
    } else {
      final updatedList = [
        allCategory,
        // favoritesCategory,
        // ...?response.getCategories,
      ];
      state = state.copyWith(
        filterCategoryList: updatedList,
      );
    }

    debugPrint(
      'LOGIN USER DATA state length-> ${state.filterCategoryList!.length}',
    );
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
    // if (index == 1) {
    //   getFanFavouriteInfluencersApiCall();
    // }
    // else
    if (index == 0) {
      fetchPopularInfluencersAndStore();
    } else {
      geetInfluencers();
    }
  }

  Future<void> getFanFavouriteInfluencersApiCall() async {
    state = state.copyWith(
      isPopularLoading: true,
    );
    try {
      final response = await _graphQLService.getFanFavouriteInfluencers();
      AppLogger.info(
        'Viewmodel fetching FanFavouriteInfluencers  list: $response',
      );
      state = state.copyWith(
        favoriteInfluencers:
            response.data?.fanFavouriteInfluencers?.influencers ?? [],
      );
      AppLogger.info(
        'Viewmodel FanFavouriteInfluencers  list: $response',
      );
    } catch (e) {
      AppLogger.error('Error fetching inluencers list: $e');
    } finally {
      state = state.copyWith(
        isPopularLoading: false,
      );
    }
  }

  Future<void> geetInfluencers() async {
    state = state.copyWith(
      isPopularLoading: true,
    );
    try {
      final response = await _graphQLService.getAllInfluencersList(
        1,
        state.selectedCategoryName,
      );
      AppLogger.info(
        'Viewmodel fetching inluencers list: $response',
      );
      final getInfluencersAllListResponse = InfluencersAllListResponse.fromJson(
        response,
      );
      AppLogger.info(
        'Viewmodel fetching inluencers list: $getInfluencersAllListResponse',
      );
      state = state.copyWith(
        influencersListResponse: getInfluencersAllListResponse,
        getInfluencers: getInfluencersAllListResponse.data?.getInfluencers,
      );
      state = state.copyWith(
        isPopularLoading: false,
      );
    } catch (e) {
      AppLogger.error('Error fetching inluencers list: $e');
    } finally {
      state = state.copyWith(
        isPopularLoading: false,
      );
    }
  }

  Future<void> fetchPopularInfluencersAndStore({
    int page = 1,
    int limit = 30,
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

  Future<void> getUpdateCatListFromTopic() async {
    loginUserData = await _secureTokenStorage.getUserData();
    if (loginUserData != null && loginUserData!.interests != null) {
      await getUpdateCatList();
    }
  }

  // void changeCategoryIndex(
  //   int index,
  //   String selectedCategory,
  //   String selectedCategoryName,
  // ) {
  //   debugPrint('SELECTED CAT -> $selectedCategory');

  //   state = state.copyWith(
  //     popularList: state.popularList,
  //     selectedCategoryIndex: index,
  //     selectedCategoryName: selectedCategory,
  //     selectedCategoryDisplayName: selectedCategoryName,
  //   );

  //   fetchPopularInfluencersAndStore();
  // }
}

final searchPageViewModelProvider =
    StateNotifierProvider<SearchPageViewModel, SearchPageState>((ref) {
  final graphQLService = ref.read(graphqlServiceProvider);
  final secureTokenStorage = ref.read(secureTokenStorageServiceProvider);
  return SearchPageViewModel(
    graphQLService,
    secureTokenStorage,
  )..init();
});
