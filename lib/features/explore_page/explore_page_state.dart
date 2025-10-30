import 'package:flutter_avatar_connex/features/dashboard/graphql/queries/login_user_data.graphql.dart';
import 'package:flutter_avatar_connex/features/explore_page/graphql/queries/fan_favourite_influencers.graphql.dart';
import 'package:flutter_avatar_connex/features/explore_page/graphql/queries/get_influencers_list.graphql.dart';
import 'package:flutter_avatar_connex/features/explore_page/model/mock_data_list.dart';

class ExplorePageState {
  ExplorePageState({
    this.popularList = const [],
    this.selectedCategoryIndex = 0,
    this.influencersListResponse,
    this.isCategoryListLoading = false,
    this.isInfluencersListLoading = false,
    this.selectedCategoryName,
    this.selectedCategoryDisplayName = 'ALL',
    this.getInfluencers,
    this.popularListData,
    this.favoriteInfluencers,
    this.filterCategoryList,
  });
  final List<MockDataList> popularList;
  final List<Query$GetInfluencers$getInfluencers>? getInfluencers;
  final int selectedCategoryIndex;
  final Query$GetInfluencers? influencersListResponse;
  final bool isCategoryListLoading;
  final bool isInfluencersListLoading;
  final String? selectedCategoryName;
  final String? selectedCategoryDisplayName;
  final List<Query$GetInfluencers$getInfluencers>? popularListData;
  final List<Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers>?
      favoriteInfluencers;
  final List<Query$Me$me$interests>? filterCategoryList;

  ExplorePageState copyWith({
    List<MockDataList>? popularList,
    int? selectedCategoryIndex,
    Query$GetInfluencers? influencersListResponse,
    bool? isCategoryListLoading,
    bool? isInfluencersListLoading,
    String? selectedCategoryName,
    String? selectedCategoryDisplayName,
    List<Query$GetInfluencers$getInfluencers>? getInfluencers,
    List<Query$GetInfluencers$getInfluencers>? popularListData,
    List<Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers>?
        favoriteInfluencers,
    List<Query$Me$me$interests>? filterCategoryList,
  }) {
    return ExplorePageState(
      popularList: popularList ?? this.popularList,
      selectedCategoryIndex:
          selectedCategoryIndex ?? this.selectedCategoryIndex,
      influencersListResponse:
          influencersListResponse ?? this.influencersListResponse,
      isCategoryListLoading:
          isCategoryListLoading ?? this.isCategoryListLoading,
      isInfluencersListLoading:
          isInfluencersListLoading ?? this.isInfluencersListLoading,
      selectedCategoryName: selectedCategoryName ?? this.selectedCategoryName,
      selectedCategoryDisplayName:
          selectedCategoryDisplayName ?? this.selectedCategoryDisplayName,
      getInfluencers: getInfluencers ?? this.getInfluencers,
      popularListData: popularListData ?? this.popularListData,
      favoriteInfluencers: favoriteInfluencers ?? this.favoriteInfluencers,
      filterCategoryList: filterCategoryList ?? this.filterCategoryList,
    );
  }
}
