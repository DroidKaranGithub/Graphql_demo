import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_state.dart';
import 'package:flutter_avatar_connex/features/my_credits/my_credit_page_viewmodel.dart';
import 'package:flutter_avatar_connex/models/category_response_list/category_response_list.dart';
import 'package:flutter_avatar_connex/models/login_user_data/login_user_data.dart';
import 'package:flutter_avatar_connex/services/graphql_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DashBoardViewModel extends StateNotifier<DashBoardState> {
  DashBoardViewModel(this._graphQLService, this._ref)
      : super(const DashBoardState());

  final GraphQLService _graphQLService;
  final Ref _ref;

  Future<void> init() async {
    await fetchLoginUserData();
    await _ref
        .watch(myCreditPageViewmodelProvider.notifier)
        .getCreditLogHistory();
  }

  void changeIndex(int index) {
    state = state.copyWith(currentIndex: index);
  }

  Future<CategoryResponseList> getCategoryList() async {
    return _graphQLService.getCategoryList();
  }

  Future<LoginUserData> fetchLoginUserData() async {
    try {
      AppLogger.info('Fetching login user data…', 'USER');

      final response = await _graphQLService.fetchLoginUserData();

      AppLogger.info(
        'Login user loaded (id=${response.ciamUserId ?? 'null'})',
        'USER',
      );

      state = state.copyWith(loginUserData: response);
      debugPrint('Login user loaded ----> $response');

      return response;
    } catch (e) {
      AppLogger.error('fetchLoginUserDataVM error', 'USER', e);
      rethrow;
    } finally {}
  }
}

final dashboardViewModelProvider =
    StateNotifierProvider.autoDispose<DashBoardViewModel, DashBoardState>(
        (ref) {
  final graphQLService = ref.watch(graphqlServiceProvider);
  final vm = DashBoardViewModel(graphQLService, ref)..init();
  return vm;
});

// final dashboardViewModelProvider =
//     StateNotifierProvider<DashBoardViewModel, DashBoardState>((ref) {
//   final graphQLService = ref.watch(graphqlServiceProvider);
//   return DashBoardViewModel(graphQLService)..init();
// });
