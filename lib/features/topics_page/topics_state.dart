import 'package:flutter_avatar_connex/features/topics_page/model/topic_list.dart';

class TopicsState {
  const TopicsState({
    this.followingTopics = const [],
    this.exploreTopics = const[
      
    ],
  });

  final List<TopicsData> followingTopics;
  final List<TopicsData> exploreTopics;

  TopicsState copyWith({
    List<TopicsData>? followingTopics,
    List<TopicsData>? exploreTopics,
  }) {
    return TopicsState(
      followingTopics: followingTopics ?? this.followingTopics,
      exploreTopics: exploreTopics ?? this.exploreTopics,
    );
  }
}
