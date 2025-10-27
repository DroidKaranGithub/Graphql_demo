import 'package:flutter_avatar_connex/features/dashboard/graphql/queries/login_user_data.graphql.dart';
import 'package:flutter_avatar_connex/features/explore_page/graphql/queries/get_categories_list.graphql.dart';

class TopicsState {
  const TopicsState({
    this.isLoading = false,
    this.isAddRemoveTopic = false,
    this.allCategoriesGraphQL,
    this.exploreCategories,
    this.followingInterest,
    this.cmsCateMap,
  });

  final bool isLoading;
  final bool isAddRemoveTopic;
  final List<Query$GetCategories$getCategories>? allCategoriesGraphQL;
  final List<Query$GetCategories$getCategories>? exploreCategories;
  final List<Query$Me$me$interests>? followingInterest;
  final List<Map<String, String?>>? cmsCateMap;

  TopicsState copyWith({
    bool? isLoading,
    bool? isAddRemoveTopic,
    List<Query$GetCategories$getCategories>? allCategoriesGraphQL,
    List<Query$GetCategories$getCategories>? exploreCategories,
    List<Query$Me$me$interests>? followingInterest,
    List<Map<String, String?>>? cmsCateMap,
  }) {
    return TopicsState(
      isLoading: isLoading ?? this.isLoading,
      isAddRemoveTopic: isAddRemoveTopic ?? this.isAddRemoveTopic,
      allCategoriesGraphQL: allCategoriesGraphQL ?? this.allCategoriesGraphQL,
      exploreCategories: exploreCategories ?? this.exploreCategories,
      followingInterest: followingInterest ?? this.followingInterest,
      cmsCateMap: cmsCateMap ?? this.cmsCateMap,
    );
  }
}
