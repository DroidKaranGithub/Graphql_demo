import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/explore_page/explore_page_state.dart';
import 'package:flutter_avatar_connex/features/explore_page/model/mock_data_list.dart';
import 'package:flutter_avatar_connex/features/provider/token_version_provider.dart';
import 'package:flutter_avatar_connex/models/category_response_list/category_response_list.dart'
    as cat;
import 'package:flutter_avatar_connex/models/dashboard_influencer_list/dashboard_influencer_list.dart';
import 'package:flutter_avatar_connex/models/influencers_list_response/influencers_all_list_response.dart';
import 'package:flutter_avatar_connex/services/graphql_service.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ExplorePageViewModel extends StateNotifier<ExplorePageState> {
  ExplorePageViewModel(this._graphQLService)
      : super(
          ExplorePageState(
            popularList: [
              MockDataList(
                image: ImageConst.demoImage1Logo,
                name: 'Jess Williams',
                name1: '@jesswilliams',
              ),
              MockDataList(
                image: ImageConst.monica,
                name: 'Monica Green',
                name1: '@monicareen',
              ),
              MockDataList(
                image: ImageConst.kylie,
                name: 'Kylie Ross',
                name1: '@kylieross',
              ),
              MockDataList(
                image: ImageConst.brianne,
                name: 'Brianne Thomas',
                name1: '@briannethomas',
              ),
              MockDataList(
                image: ImageConst.demoImage1Logo,
                name: 'Jess Williams',
                name1: '@jesswilliams',
              ),
              MockDataList(
                image: ImageConst.monica,
                name: 'Monica Green',
                name1: '@monicareen',
              ),
              MockDataList(
                image: ImageConst.kylie,
                name: 'Kylie Ross',
                name1: '@kylieross',
              ),
              MockDataList(
                image: ImageConst.brianne,
                name: 'Brianne Thomas',
                name1: '@briannethomas',
              ),
              MockDataList(
                image: ImageConst.demoImage1Logo,
                name: 'Jess Williams',
                name1: '@jesswilliams',
              ),
              MockDataList(
                image: ImageConst.monica,
                name: 'Monica Green',
                name1: '@monicareen',
              ),
              MockDataList(
                image: ImageConst.kylie,
                name: 'Kylie Ross',
                name1: '@kylieross',
              ),
              MockDataList(
                image: ImageConst.brianne,
                name: 'Brianne Thomas',
                name1: '@briannethomas',
              ),
            ],
          ),
        );

  final GraphQLService _graphQLService;

  Future<void> init() async {
    // Add a small delay to ensure token is fully available
    state = state.copyWith(
      isCategoryListLoading: true,
      isInfluencersListLoading: true,
    );
    await Future<void>.delayed(const Duration(milliseconds: 800), () async {
      await Future.any(
        [
          getCategories(),
          // geetInfluencers(),
          geetDashboardInfluencers(),
        ],
      );
    });
  }

  Future<void> getCategories() async {
    try {
      final response = await _graphQLService.getCategoryList();

      // Add a dummy "ALL" category at the beginning
      const allCategory = cat.Category(
        id: '0',
        name: 'ALL',
        description: 'All categories',
        active: true,
        displayName: 'ALL',
        createdAt: '',
        updatedAt: '',
        cms_category_id: '',
      );

      const favoritesCategory = cat.Category(
        id: '1', // pick an id that won't collide with backend ids
        name: 'My Favorites',
        description: 'My Favorites',
        active: true,
        displayName: 'My Favorites',
        createdAt: '',
        updatedAt: '',
        cms_category_id: '',
      );
      final updatedList = [
        allCategory,
        favoritesCategory,
        ...?response.getCategories,
      ];
      //
      state = state.copyWith(
        categoryList: response.copyWith(getCategories: updatedList),
      );
    } catch (e) {
      AppLogger.error('Error fetching categories: $e');
    } finally {
      state = state.copyWith(
        isCategoryListLoading: false,
      );
    }
  }

  Future<void> geetInfluencers() async {
    state = state.copyWith(
      isInfluencersListLoading: true,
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
        isInfluencersListLoading: false,
      );
    } catch (e) {
      AppLogger.error('Error fetching inluencers list: $e');
    } finally {
      state = state.copyWith(
        isInfluencersListLoading: false,
      );
    }
  }

  Future<void> geetDashboardInfluencers() async {
    state = state.copyWith(
      isInfluencersListLoading: true,
    );
    try {
      final response = await _graphQLService.getDashBoardInfluencersList();
      AppLogger.info(
        'Viewmodel fetching Dashboard inluencers list: $response',
      );
      final getDashboardListResponse = GetDashboard.fromJson(
        response['data']['getDashboard'] as Map<String, dynamic>,
      );
      AppLogger.info(
        'Viewmodel Dashboard inluencers list: $getDashboardListResponse',
      );
      state = state.copyWith(
        popularListData:
            getDashboardListResponse.influencerCategoryWise?.popular ?? [],
        technology:
            getDashboardListResponse.influencerCategoryWise?.technology ?? [],
        travel: getDashboardListResponse.influencerCategoryWise?.travel ?? [],
        lifestyle:
            getDashboardListResponse.influencerCategoryWise?.lifestyle ?? [],
        food: getDashboardListResponse.influencerCategoryWise?.food ?? [],
        fitness: getDashboardListResponse.influencerCategoryWise?.fitness ?? [],
      );
      state = state.copyWith(
        isInfluencersListLoading: false,
      );
    } catch (e) {
      AppLogger.error('Error fetching inluencers list: $e');
    } finally {
      state = state.copyWith(
        isInfluencersListLoading: false,
      );
    }
  }

  Future<void> geetFanFavouriteInfluencersApiCall() async {
    state = state.copyWith(
      isInfluencersListLoading: true,
    );
    try {
      final response = await _graphQLService.getFanFavouriteInfluencers();
      AppLogger.info(
        'Viewmodel fetching FanFavouriteInfluencers  list: $response',
      );
      // final getDashboardListResponse = GetDashboard.fromJson(
      //   response['data']['getDashboard'] as Map<String, dynamic>,
      // );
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
        isInfluencersListLoading: false,
      );
    }
  }

  void toggleFavorite(int index) {
    final updatedList = List<MockDataList>.from(state.popularList);
    final item = updatedList[index];
    updatedList[index] = item.copyWith(isFavorite: !item.isFavorite);
    state = state.copyWith(popularList: updatedList);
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
    if (index == 1) {
      geetFanFavouriteInfluencersApiCall();
    } else {
      geetInfluencers();
    }
  }

  void updateInfluencersList(
    List<Influencer> newList, {
    required bool isDashboard,
  }) {
    if (isDashboard) {
      state = state.copyWith(
        popularListData: newList,
      );
    } else {
      final resp = state.influencersListResponse;
      if (resp == null) return;
      state = state.copyWith(
        influencersListResponse: resp.copyWith(
          data: resp.data?.copyWith(
            getInfluencers: newList,
          ),
        ),
      );
    }
  }
}

// final explorePageViewModelProvider =
//     StateNotifierProvider<ExplorePageViewModel, ExplorePageState>((ref) {
//   final graphQLService = ref.watch(graphqlServiceProvider);
//   return ExplorePageViewModel(graphQLService)..init();
// });

final explorePageViewModelProvider =
    StateNotifierProvider.autoDispose<ExplorePageViewModel, ExplorePageState>(
        (ref) {
  // Rebuild when login/logout/refresh happens
  ref.watch(tokenVersionProvider);

  final graphQL = ref.watch(graphqlServiceProvider);
  final vm = ExplorePageViewModel(graphQL);

  // Kick off fetch on creation (use microtask to avoid “setState during build”)
  Future.microtask(vm.init);
  return vm;
});
