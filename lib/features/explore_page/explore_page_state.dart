import 'package:flutter_avatar_connex/features/explore_page/model/mock_data_list.dart';
import 'package:flutter_avatar_connex/models/category_response_list/category_response_list.dart';
import 'package:flutter_avatar_connex/models/influencers_list_response/get_influencers_all_list_response.dart';

class ExplorePageState {
  ExplorePageState({
    this.popularList = const [],
    this.selectedCategoryIndex = 0,
    this.categoryList,
    this.influencersListResponse,
    this.isCategoryListLoading = false,
    this.isInfluencersListLoading = false,
  });
  final List<MockDataList> popularList;
  final int selectedCategoryIndex;
  final CategoryResponseList? categoryList;
  final GetInfluencersAllListResponse? influencersListResponse;
  final bool isCategoryListLoading;
  final bool isInfluencersListLoading;

  ExplorePageState copyWith({
    List<MockDataList>? popularList,
    int? selectedCategoryIndex,
    CategoryResponseList? categoryList,
    GetInfluencersAllListResponse? influencersListResponse,
    bool? isCategoryListLoading,
    bool? isInfluencersListLoading,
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
    );
  }
}
