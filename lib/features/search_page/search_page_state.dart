 
import 'package:flutter_avatar_connex/features/explore_page/model/mock_data_list.dart';
import 'package:flutter_avatar_connex/models/popular_influencer/popular_influencer_response.dart';
 
class SearchPageState {
  const SearchPageState({
    this.popularList = const [],
    this.searchFieldFocus = false,
    this.selectedTopicIndex = -1,
    this.searchText = '',
    this.isSubmitted = false,
    this.searchPageIndex = 0,
    this.isPopularLoading = false,
    this.popularError,
    this.popularInfluencersListResponse,
    this.popularPagination,
    this.selectedPopularInfluencerIndex = 0,
  });
final List<MockDataList> popularList;
  final bool searchFieldFocus;
  final int selectedTopicIndex;
  final String searchText;
  final bool isSubmitted;
  final int searchPageIndex;
  final bool isPopularLoading;
  final String? popularError;
  final PopularInfluencerResponse? popularInfluencersListResponse;
  final Pagination? popularPagination;
  final int selectedPopularInfluencerIndex;
 
  SearchPageState copyWith({
    List<MockDataList>? popularList,
    bool? searchFieldFocus,
    int? selectedTopicIndex,
    String? searchText,
    bool? isSubmitted,
    int? searchPageIndex,
    bool? isPopularLoading,
    String? popularError,
    PopularInfluencerResponse? popularInfluencersListResponse,
    Pagination? popularPagination,
    int? selectedPopularInfluencerIndex,
  }) {
    return SearchPageState(
      popularList: popularList ?? this.popularList,
      searchFieldFocus: searchFieldFocus ?? this.searchFieldFocus,
      selectedTopicIndex: selectedTopicIndex ?? this.selectedTopicIndex,
      searchText: searchText ?? this.searchText,
      isSubmitted: isSubmitted ?? this.isSubmitted,
      searchPageIndex: searchPageIndex ?? this.searchPageIndex,
      isPopularLoading: isPopularLoading ?? this.isPopularLoading,
      popularError: popularError,
      popularInfluencersListResponse: popularInfluencersListResponse ?? this.popularInfluencersListResponse,
      popularPagination: popularPagination ?? this.popularPagination,
      selectedPopularInfluencerIndex:
          selectedPopularInfluencerIndex ?? this.selectedPopularInfluencerIndex,
    );
  }
}
