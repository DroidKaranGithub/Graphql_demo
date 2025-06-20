class TopicsData {
  TopicsData({
    this.icons,
    this.topicName,
    this.isFollowing = false,
  });
  final String? icons;
  final String? topicName;
  final bool isFollowing;

  TopicsData copyWith({
    String? icons,
    String? topicName,
    bool? isFollowing,
  }) {
    return TopicsData(
      icons: icons ?? this.icons,
      topicName: topicName ?? this.topicName,
      isFollowing: isFollowing ?? this.isFollowing,
    );
  }
}
