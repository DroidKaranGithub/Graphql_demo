import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_viewmodel.dart';
import 'package:flutter_avatar_connex/features/dashboard/graphql/queries/login_user_data.graphql.dart';
import 'package:flutter_avatar_connex/features/explore_page/explore_page_viewmodel.dart';
import 'package:flutter_avatar_connex/features/explore_page/graphql/queries/get_categories_list.graphql.dart';
import 'package:flutter_avatar_connex/features/search_page/search_page_viewmodel.dart';
import 'package:flutter_avatar_connex/features/topics_page/graphql_schema/schema.graphql.dart';
import 'package:flutter_avatar_connex/features/topics_page/topics_state.dart';
import 'package:flutter_avatar_connex/services/graphql_service.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TopicsViewModel extends StateNotifier<TopicsState> {
  TopicsViewModel(
    this._graphQLService,
    this._secureTokenStorageService,
    this._ref,
  ) : super(const TopicsState());
  final GraphQLService _graphQLService;
  final SecureTokenStorageService _secureTokenStorageService;
  final Ref _ref;
  Query$Me$me? loginUserData;

  Future<void> init() async {
    loginUserData = await _secureTokenStorageService.getUserData();
    if (loginUserData != null) {
      state = state.copyWith(
        followingInterest: loginUserData!.interests,
      );
      await getCategories();
      AppLogger.info('LOGIN USER DATA: ${loginUserData?.interests!.length}');
      AppLogger.info(
        'LOGIN USER DATA State: ${state.followingInterest!.length}',
      );
    }
  }

  void addToFollowing(
    Query$GetCategories$getCategories addCatList,
    BuildContext context,
  ) {
    state = state.copyWith(
      cmsCateMap: state.followingInterest?.map((item) {
            return Input$InterestInput(cms_category_id: item.cms_category_id!);
          }).toList() ??
          []
        ..add(
          Input$InterestInput(
            cms_category_id: addCatList.cms_category_id!,
          ),
        ),
    );
    getUpdateUserInerest(
      state.cmsCateMap,
      isAdded: true,
      addCatItem: addCatList,
      context,
    );
  }

  void removeFromFollowing(
    Query$Me$me$interests addCatList,
    BuildContext context,
  ) {
    AppLogger.info('LOGIN USER cmsCateMap: ${state.cmsCateMap}');
    state = state.copyWith(
      cmsCateMap: state.cmsCateMap!
          .where(
            (item) => item.cms_category_id != addCatList.cms_category_id,
          )
          .toList(),
    );
    // getUpdateUserInerest(
    //   state.cmsCateMap,
    //   context,
    //   isAdded: false,
    //   addInterestItem: addCatList,
    // );
  }

  Future<void> getCategories() async {
    state = state.copyWith(
      isLoading: true,
    );
    try {
      final response = await _graphQLService.getCategoryList();
      state = state.copyWith(allCategoriesGraphQL: response?.getCategories);
      AppLogger.info('getCategoryList categories: $response');
      await Future.delayed(const Duration(seconds: 2), updateList);
    } catch (e) {
      AppLogger.error('Error fetching categories: $e');
    } finally {
      state = state.copyWith(
        isLoading: false,
      );
    }
  }

  void updateList() {
    final data = state.allCategoriesGraphQL!
        .where(
          (category) => (state.followingInterest ?? []).any(
            (interest) => interest.cms_category_id == category.cms_category_id,
          ),
        )
        .toList();
    debugPrint('LOGIN USER DATA -> ${data.length}');
    state = state.copyWith(
      followingInterest: state.followingInterest,
      exploreCategories: state.allCategoriesGraphQL!
          .where(
            (category) => !(state.followingInterest ?? []).any(
              (interest) =>
                  interest.cms_category_id == category.cms_category_id,
            ),
          )
          .toList(),
      isLoading: false,
      cmsCateMap: state.followingInterest?.map((item) {
            return Input$InterestInput(cms_category_id: item.cms_category_id!);
          }).toList() ??
          [],
    );
  }

  Future<void> getUpdateUserInerest(
    List<Input$InterestInput>? cmsCateMap,
    BuildContext context, {
    required bool isAdded,
    Query$GetCategories$getCategories? addCatItem,
    Query$Me$me$interests? addInterestItem,
  }) async {
    state = state.copyWith(
      isAddRemoveTopic: true,
    );
    try {
      final response =
          await _graphQLService.getUpdateUserInterests(cmsCateMap!);
      AppLogger.info('getUpdateUserInerest UPDATE USER INTEREST -> $response');
      if (response?.updateUserInterests.success ?? false) {
        if (isAdded) {
          final userInterest = Query$Me$me$interests(
            active: addCatItem!.active,
            base64Icon: addCatItem.base64Icon,
            cms_category_id: addCatItem.cms_category_id,
            description: addCatItem.description,
            displayName: addCatItem.displayName,
            icon: addCatItem.base64Icon,
            id: addCatItem.id,
            name: addCatItem.name,
          );
          state = state.copyWith(
            followingInterest: [
              ...state.followingInterest ?? [],
              userInterest,
            ],
          );
        } else {
          state = state.copyWith(
            followingInterest: state.followingInterest!
                .where(
                  (item) =>
                      item.cms_category_id != addInterestItem!.cms_category_id,
                )
                .toList(),
          );
        }
      }

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            content: Text(
              response!.updateUserInterests.message!,
            ),
            backgroundColor: Colors.green,
          ),
        );
      }
      updateList();
      await _ref.read(dashboardViewModelProvider.notifier).fetchLoginUserData();
      await _ref
          .read(explorePageViewModelProvider.notifier)
          .getUpdateCatListFromTopic();
      await _ref
          .read(searchPageViewModelProvider.notifier)
          .getUpdateCatListFromTopic();
    } catch (e) {
      AppLogger.error('Error fetching getUpdateUserInerest: $e');
    } finally {
      state = state.copyWith(
        isAddRemoveTopic: false,
      );
    }
  }
}

final topicsViewModelProvider =
    StateNotifierProvider.autoDispose<TopicsViewModel, TopicsState>((ref) {
  final graphQlService = ref.read(graphqlServiceProvider);
  final secureTokenStorage = ref.read(secureTokenStorageServiceProvider);
  return TopicsViewModel(graphQlService, secureTokenStorage, ref)..init();
});
