import 'package:flutter_avatar_connex/models/category_response_list/category_response_list.dart';
import 'package:flutter_avatar_connex/models/login_user_data/login_user_data.dart'
    show Interest;

class TopicsState {
  const TopicsState({
    this.isLoading = false,
    this.isAddRemoveTopic = false,
    this.allCategories,
    this.exploreCategories,
    this.followingInterest,
    this.cmsCateMap,
  });

  final bool isLoading;
  final bool isAddRemoveTopic;
  final List<Category>? allCategories;
  final List<Category>? exploreCategories;
  final List<Interest>? followingInterest;
  final List<Map<String, String?>>? cmsCateMap;

  TopicsState copyWith({
    bool? isLoading,
    bool? isAddRemoveTopic,
    List<Category>? allCategories,
    List<Category>? exploreCategories,
    List<Interest>? followingInterest,
    List<Map<String, String?>>? cmsCateMap,
  }) {
    return TopicsState(
      isLoading: isLoading ?? this.isLoading,
      isAddRemoveTopic: isAddRemoveTopic ?? this.isAddRemoveTopic,
      allCategories: allCategories ?? this.allCategories,
      exploreCategories: exploreCategories ?? this.exploreCategories,
      followingInterest: followingInterest ?? this.followingInterest,
      cmsCateMap: cmsCateMap ?? this.cmsCateMap,
    );
  }
}
