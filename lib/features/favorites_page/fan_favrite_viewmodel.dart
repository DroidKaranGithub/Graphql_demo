import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/explore_page/explore_page_viewmodel.dart';
import 'package:flutter_avatar_connex/features/favorites_page/fan_favorite_page_state.dart';
import 'package:flutter_avatar_connex/services/graphql_service.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class FanFavriteViewModel extends StateNotifier<FanFavoritePageState> {
  FanFavriteViewModel(
    this._ref,
    this._graphQLService,
  ) : super(const FanFavoritePageState());

  final Ref _ref;
  final GraphQLService _graphQLService;
  Future<void> init() async {
    await getFanFavouriteInfluencersApiCall();
  }

  Future<void> getFanFavouriteInfluencersApiCall() async {
    state = state.copyWith(
      isLoading: true,
    );
    try {
      final response = await _graphQLService.getFanFavouriteInfluencers();
      AppLogger.info(
        'Viewmodel fetching FanFavouriteInfluencers  list: $response',
      );
      state = state.copyWith(
        favoriteInfluencers:
            response.data?.fanFavouriteInfluencers?.influencers ?? [],
      );
      AppLogger.info(
        'Viewmodel FanFavouriteInfluencers  list: $response',
      );
    } catch (e) {
      AppLogger.error('Error fetching inluencers list: $e');
    } finally {
      state = state.copyWith(
        isLoading: false,
      );
    }
  }

  Future<void> fanFavUnFavApiCall(
    BuildContext context,
    String influencerId, {
    required bool isLiked,
  }) async {
    try {
      final response = await _graphQLService.fanLikeUnLikeApiCall(
        isLiked: isLiked,
        influencerId,
      );
      debugPrint('fanFavUnFavApiCall Response: $response');
      // Manually update the payment methods list instead of refetching

      state = state.copyWith(
        favoriteInfluencers: (state.favoriteInfluencers ?? const [])
            .where((i) => i.id.toString() != influencerId) // keep others
            .toList(),
      );
      await _ref
          .read(explorePageViewModelProvider.notifier)
          .getFanFavouriteInfluencersApiCall();
    } catch (e) {
      AppLogger.error('Error fetching setDefaultPaymentMethod: $e');
    } finally {}
  }
}

final fanFavriteViewModelProvider =
    StateNotifierProvider<FanFavriteViewModel, FanFavoritePageState>((ref) {
  final graphQL = ref.watch(graphqlServiceProvider);
  return FanFavriteViewModel(ref, graphQL)..init();
});
