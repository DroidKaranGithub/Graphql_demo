import 'package:flutter_avatar_connex/features/explore_page/model/mock_data_list.dart';
import 'package:flutter_avatar_connex/models/category_response_list/category_response_list.dart';
import 'package:flutter_avatar_connex/models/fan_favourite_influencer/fan_favourite_Influencers.dart';
import 'package:flutter_avatar_connex/models/influencers_list_response/influencers_all_list_response.dart' hide Interest;
import 'package:flutter_avatar_connex/models/login_user_data/login_user_data.dart';
// import 'package:flutter_avatar_connex/models/influencers_list_response/influencers_all_list_response.dart';

class ExplorePageState {
  ExplorePageState({
    this.popularList = const [],
    this.selectedCategoryIndex = 0,
    this.categoryList,
    this.influencersListResponse,
    this.isCategoryListLoading = false,
    this.isInfluencersListLoading = false,
    this.selectedCategoryName,
    this.selectedCategoryDisplayName = 'ALL',
    this.getInfluencers,
    this.popularListData,
    this.technology,
    this.travel,
    this.lifestyle,
    this.food,
    this.fitness,
    this.favoriteInfluencers,
    this.filterCategoryList,
  });
  final List<MockDataList> popularList;
  final List<Influencer>? getInfluencers;
  final int selectedCategoryIndex;
  final CategoryResponseList? categoryList;
  final InfluencersAllListResponse? influencersListResponse;
  final bool isCategoryListLoading;
  final bool isInfluencersListLoading;
  final String? selectedCategoryName;
  final String? selectedCategoryDisplayName;
  final List<Influencer>? popularListData;
  final List<Influencer>? technology;
  final List<Influencer>? travel;
  final List<Influencer>? lifestyle;
  final List<Influencer>? food;
  final List<Influencer>? fitness;
  final List<MyFavoritesInfluencer>? favoriteInfluencers;
  final List<Interest>? filterCategoryList;

  ExplorePageState copyWith({
    List<MockDataList>? popularList,
    int? selectedCategoryIndex,
    CategoryResponseList? categoryList,
    InfluencersAllListResponse? influencersListResponse,
    bool? isCategoryListLoading,
    bool? isInfluencersListLoading,
    String? selectedCategoryName,
    String? selectedCategoryDisplayName,
    List<Influencer>? getInfluencers,
    List<Influencer>? popularListData,
    List<Influencer>? technology,
    List<Influencer>? travel,
    List<Influencer>? lifestyle,
    List<Influencer>? food,
    List<Influencer>? fitness,
    List<MyFavoritesInfluencer>? favoriteInfluencers,
    List<Interest>? filterCategoryList,
  }) {
    return ExplorePageState(
      popularList: popularList ?? this.popularList,
      selectedCategoryIndex:
          selectedCategoryIndex ?? this.selectedCategoryIndex,
      categoryList: categoryList ?? this.categoryList,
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
      technology: technology ?? this.technology,
      travel: travel ?? this.travel,
      lifestyle: lifestyle ?? this.lifestyle,
      food: food ?? this.food,
      fitness: fitness ?? this.fitness,
      favoriteInfluencers: favoriteInfluencers ?? this.favoriteInfluencers,
      filterCategoryList: filterCategoryList ?? this.filterCategoryList,
    );
  }
}
