import 'package:flutter_avatar_connex/features/dashboard/graphql/queries/login_user_data.graphql.dart';
import 'package:flutter_avatar_connex/features/explore_page/graphql/queries/get_categories_list.graphql.dart';
import 'package:flutter_avatar_connex/features/topics_page/graphql_schema/schema.graphql.dart';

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
  final List<Input$InterestInput>? cmsCateMap;

  TopicsState copyWith({
    bool? isLoading,
    bool? isAddRemoveTopic,
    List<Query$GetCategories$getCategories>? allCategoriesGraphQL,
    List<Query$GetCategories$getCategories>? exploreCategories,
    List<Query$Me$me$interests>? followingInterest,
    List<Input$InterestInput>? cmsCateMap,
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
