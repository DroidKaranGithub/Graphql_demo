import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/dashboard/graphql/queries/login_user_data.graphql.dart';
import 'package:flutter_avatar_connex/features/explore_page/explore_page_state.dart';
import 'package:flutter_avatar_connex/features/explore_page/model/mock_data_list.dart';
import 'package:flutter_avatar_connex/features/provider/token_version_provider.dart';
import 'package:flutter_avatar_connex/models/dashboard_influencer_list/dashboard_influencer_list.dart';
import 'package:flutter_avatar_connex/models/influencers_list_response/influencers_all_list_response.dart'
    hide Interest;
import 'package:flutter_avatar_connex/services/graphql_service.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ExplorePageViewModel extends StateNotifier<ExplorePageState> {
  ExplorePageViewModel(
    this._graphQLService,
    this._secureTokenStorage,
  ) : super(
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
  final SecureTokenStorageService _secureTokenStorage;
  Query$Me$me? loginUserData;
  Future<void> init() async {
    // Add a small delay to ensure token is fully available
    state = state.copyWith(
      isCategoryListLoading: true,
      isInfluencersListLoading: true,
    );
    await Future<void>.delayed(const Duration(milliseconds: 800), () async {
      await Future.microtask(() async {
        loginUserData = await _secureTokenStorage.getUserData();
        await getCategories();
        await getDashboardInfluencers();
        // geetInfluencers(),
      });
    });
  }

  Future<void> getUpdateCatListFromTopic() async {
    loginUserData = await _secureTokenStorage.getUserData();
    if (loginUserData != null && loginUserData!.interests != null) {
      await getUpdateCatList();
    }
  }

  Future<void> getCategories() async {
    try {
      AppLogger.info('Viewmodel getCategoryList:-> calling');
      final response = await _graphQLService.getCategoryList();
      AppLogger.info(
        'Viewmodel getCategoryList:-> data: ${response?.getCategories.length}',
      );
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

    final favoritesCategory = Query$Me$me$interests(
      id: '1', // pick an id that won't collide with backend ids
      name: 'My Favorites',
      description: 'My Favorites',
      active: true,
      displayName: 'My Favorites',
    );
    debugPrint('LOGIN USER DATA -> $loginUserData');
    debugPrint(
      'LOGIN USER DATA length-> ${loginUserData!.interests!.length}',
    );
    if (loginUserData != null &&
        (loginUserData!.interests != null &&
            loginUserData!.interests!.isNotEmpty)) {
      final updatedList = [
        allCategory,
        favoritesCategory,
        ...?loginUserData!.interests,
      ] ;
      state = state.copyWith(
        filterCategoryList: updatedList,
      );
    } else {
      final updatedList = [
        allCategory,
        favoritesCategory,
        // ...?response.getCategories,
      ];
      state = state.copyWith(
        filterCategoryList: updatedList,
      );
    }

    debugPrint(
      'LOGIN USER DATA state length-> ${state.filterCategoryList!.length}',
    );

    //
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

  Future<void> getDashboardInfluencers() async {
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

  Future<void> getFanFavouriteInfluencersApiCall() async {
    state = state.copyWith(
      isInfluencersListLoading: true,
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
      getFanFavouriteInfluencersApiCall();
    } else if (index == 0) {
      getDashboardInfluencers();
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

  final graphQL = ref.read(graphqlServiceProvider);
  final secureTokenStorage = ref.read(secureTokenStorageServiceProvider);
  final vm = ExplorePageViewModel(graphQL, secureTokenStorage);

  // Kick off fetch on creation (use microtask to avoid “setState during build”)
  Future.microtask(vm.init);
  return vm;
});
