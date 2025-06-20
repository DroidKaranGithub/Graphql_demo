import 'package:flutter_avatar_connex/features/topics_page/model/topic_list.dart';
import 'package:flutter_avatar_connex/features/topics_page/topics_state.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TopicsViewModel extends StateNotifier<TopicsState> {
  TopicsViewModel() : super(const TopicsState()) {
    _initializeTopics();
  }

  void _initializeTopics() {
    final initialExploreTopics = <TopicsData>[
      TopicsData(icons: ImageConst.exerciseLogo, topicName: 'FITNESS'),
      TopicsData(icons: ImageConst.cottageLogo, topicName: 'HOME'),
      TopicsData(icons: ImageConst.lifestyleIcons, topicName: 'LIFESTYLE'),
      TopicsData(icons: ImageConst.brushLogo, topicName: 'ART & CULTURE'),
      TopicsData(icons: ImageConst.bookLogo, topicName: 'BOOKS'),
      TopicsData(icons: ImageConst.skilletLogo, topicName: 'COOKING'),
      TopicsData(icons: ImageConst.dancingLogo, topicName: 'DANCING'),
      TopicsData(icons: ImageConst.healthLogo, topicName: 'HEALTH'),
      TopicsData(icons: ImageConst.musicNoteLogo, topicName: 'MUSIC'),
      TopicsData(icons: ImageConst.cameraLogo, topicName: 'PHOTOGRAPHY'),
      TopicsData(icons: ImageConst.scienceLogo, topicName: 'SCIENCE'),
      TopicsData(icons: ImageConst.sportsLogo, topicName: 'SPORTS'),
    ];
    state = state.copyWith(exploreTopics: initialExploreTopics);
  }

  void addToFollowing(TopicsData topic) {
    if (!state.followingTopics.contains(topic)) {
      final updatedTopic = topic.copyWith(isFollowing: true);
      final updatedExplore = state.exploreTopics
          .where((e) => e.topicName != topic.topicName)
          .toList();
      final updatedFollowing = [...state.followingTopics, updatedTopic];
      state = state.copyWith(
        followingTopics: updatedFollowing,
        exploreTopics: updatedExplore,
      );
    }
  }

  void removeFromFollowing(TopicsData topic) {
    final updatedTopic = topic.copyWith(isFollowing: false);
    final updatedFollowing = state.followingTopics
        .where((e) => e.topicName != topic.topicName)
        .toList();
    final updatedExplore = [...state.exploreTopics, updatedTopic];
    state = state.copyWith(
      followingTopics: updatedFollowing,
      exploreTopics: updatedExplore,
    );
  }
}

final topicsViewModelProvider =
    StateNotifierProvider<TopicsViewModel, TopicsState>((ref) {
  return TopicsViewModel();
});
