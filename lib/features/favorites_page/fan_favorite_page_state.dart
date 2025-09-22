import 'package:flutter_avatar_connex/models/fan_favourite_influencer/fan_favourite_Influencers.dart';

class FanFavoritePageState {
  const FanFavoritePageState({
    this.isLoading = false,
    this.favoriteInfluencers,
  });

  final bool isLoading;
  final List<MyFavoritesInfluencer>? favoriteInfluencers;

  FanFavoritePageState copyWith({
    bool? isLoading,
    List<MyFavoritesInfluencer>? favoriteInfluencers,
  }) {
    return FanFavoritePageState(
      isLoading: isLoading ?? this.isLoading,
      favoriteInfluencers: favoriteInfluencers ?? this.favoriteInfluencers,
    );
  }
}
