import 'package:flutter_avatar_connex/features/explore_page/graphql/queries/fan_favourite_influencers.graphql.dart';

class FanFavoritePageState {
  const FanFavoritePageState({
    this.isLoading = false,
    this.favoriteInfluencers,
  });

  final bool isLoading;
  final List<Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers>?
      favoriteInfluencers;

  FanFavoritePageState copyWith({
    bool? isLoading,
    List<Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers>?
        favoriteInfluencers,
  }) {
    return FanFavoritePageState(
      isLoading: isLoading ?? this.isLoading,
      favoriteInfluencers: favoriteInfluencers ?? this.favoriteInfluencers,
    );
  }
}
