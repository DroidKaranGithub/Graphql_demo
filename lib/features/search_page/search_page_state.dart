import 'package:flutter_avatar_connex/features/dashboard/graphql/queries/login_user_data.graphql.dart';
import 'package:flutter_avatar_connex/features/explore_page/graphql/queries/fan_favourite_influencers.graphql.dart';
import 'package:flutter_avatar_connex/features/explore_page/graphql/queries/get_influencers_list.graphql.dart';
import 'package:flutter_avatar_connex/features/explore_page/model/mock_data_list.dart';
import 'package:flutter_avatar_connex/features/search_page/graphql/queries/popular_influencers_list.graphql.dart';

class SearchPageState {
  const SearchPageState({
    this.popularList = const [],
    this.searchFieldFocus = false,
    this.selectedTopicIndex = 0,
    this.selectedCategoryIndex = 0,
    this.searchText = '',
    this.isSubmitted = false,
    this.searchPageIndex = 0,
    this.isPopularLoading = false,
    this.popularError,
    this.popularInfluencersListResponse,
    this.popularPagination,
    this.selectedPopularInfluencerIndex = 0,
    this.selectedCategoryName,
    this.selectedCategoryDisplayName = 'ALL',
    this.favoriteInfluencers,
    this.influencersListResponse,
    this.getInfluencers,
    this.filterCategoryList,
    this.isCategoryListLoading = false,
  });
  final List<MockDataList> popularList;
  final bool searchFieldFocus;
  final int selectedTopicIndex;
  final String searchText;
  final bool isSubmitted;
  final bool isCategoryListLoading;
  final int searchPageIndex;
  final bool isPopularLoading;
  final String? popularError;
  final Query$PopularInfluencers? popularInfluencersListResponse;
  final Query$PopularInfluencers$popularInfluencers$pagination?
      popularPagination;
  final int selectedPopularInfluencerIndex;
  final String? selectedCategoryName;
  final int selectedCategoryIndex;
  final String? selectedCategoryDisplayName;
  final List<Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers>?
      favoriteInfluencers;
  final Query$GetInfluencers? influencersListResponse;
  final List<Query$GetInfluencers$getInfluencers>? getInfluencers;
  final List<Query$Me$me$interests>? filterCategoryList;

  SearchPageState copyWith({
    List<MockDataList>? popularList,
    int? selectedCategoryIndex,
    bool? searchFieldFocus,
    int? selectedTopicIndex,
    String? searchText,
    bool? isSubmitted,
    bool? isCategoryListLoading,
    int? searchPageIndex,
    bool? isPopularLoading,
    String? popularError,
    Query$PopularInfluencers? popularInfluencersListResponse,
    Query$PopularInfluencers$popularInfluencers$pagination? popularPagination,
    int? selectedPopularInfluencerIndex,
    String? selectedCategoryName,
    String? selectedCategoryDisplayName,
    List<Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers>?
        favoriteInfluencers,
    Query$GetInfluencers? influencersListResponse,
    List<Query$GetInfluencers$getInfluencers>? getInfluencers,
    List<Query$Me$me$interests>? filterCategoryList,
  }) {
    return SearchPageState(
      popularList: popularList ?? this.popularList,
      selectedCategoryIndex:
          selectedCategoryIndex ?? this.selectedCategoryIndex,
      searchFieldFocus: searchFieldFocus ?? this.searchFieldFocus,
      selectedTopicIndex: selectedTopicIndex ?? this.selectedTopicIndex,
      searchText: searchText ?? this.searchText,
      isSubmitted: isSubmitted ?? this.isSubmitted,
      searchPageIndex: searchPageIndex ?? this.searchPageIndex,
      isPopularLoading: isPopularLoading ?? this.isPopularLoading,
      popularError: popularError,
      popularInfluencersListResponse:
          popularInfluencersListResponse ?? this.popularInfluencersListResponse,
      popularPagination: popularPagination ?? this.popularPagination,
      selectedPopularInfluencerIndex:
          selectedPopularInfluencerIndex ?? this.selectedPopularInfluencerIndex,
      selectedCategoryName: selectedCategoryName ?? this.selectedCategoryName,
      selectedCategoryDisplayName:
          selectedCategoryDisplayName ?? this.selectedCategoryDisplayName,
      favoriteInfluencers: favoriteInfluencers ?? this.favoriteInfluencers,
      influencersListResponse:
          influencersListResponse ?? this.influencersListResponse,
      getInfluencers: getInfluencers ?? this.getInfluencers,
      filterCategoryList: filterCategoryList ?? this.filterCategoryList,
      isCategoryListLoading:
          isCategoryListLoading ?? this.isCategoryListLoading,
    );
  }
}
