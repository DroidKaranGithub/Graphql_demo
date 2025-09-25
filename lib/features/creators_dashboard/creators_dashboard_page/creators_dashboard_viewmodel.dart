import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/creators_dashboard_page/creators_dashboard_state.dart';
import 'package:flutter_avatar_connex/models/login_user_data/login_user_data.dart';
import 'package:flutter_avatar_connex/services/graphql_finance_service.dart';
import 'package:flutter_avatar_connex/services/graphql_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CreatorsDashboardViewmodel extends StateNotifier<CreatorsDashboardState> {
  CreatorsDashboardViewmodel(
    this._graphQLService,
    this._graphQLFinanceService,
  ) : super(const CreatorsDashboardState());

  final GraphQLService _graphQLService;
  final GraphQlFinanceService _graphQLFinanceService;

  void toggleUpDown() {
    state = state.copyWith(
      isToggleUp: !state.isToggleUp,
    );
  }

  Future<void> init() async {
    await fetchLoginUserData();
  }

  Future<LoginUserData> fetchLoginUserData() async {
    state = state.copyWith(isLoading: true);
    try {
      AppLogger.info('Fetching login user data…', 'USER');

      final response = await _graphQLService.fetchLoginUserData();

      AppLogger.info(
        'Login user loaded (id=${response.ciamUserId ?? 'null'})',
        'USER',
      );
      state = state.copyWith(loginUserData: response, isLoading: false);
      debugPrint('Login user loaded ----> $response');

      return response;
    } catch (e) {
      AppLogger.error('fetchLoginUserDataVM error', 'USER', e);
      state = state.copyWith(isLoading: false);
      rethrow;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> callDashboardApis() async {
    await Future.microtask(() {
      fetchSubScribersCountData(
        state.loginUserData?.influencerId ?? '1',
      );
    });
  }

  Future<void> fetchSubScribersCountData(
    String influencerId,
  ) async {
    state = state.copyWith(
      issSubCount: true,
    );
    try {
      final response =
          await _graphQLFinanceService.getSubscriberCountAcrossAllPlans(
        '1',
      );
      AppLogger.info(
        'Total Subscribers Count: $response',
        'FINANCE',
      );
    } catch (e) {
      AppLogger.error('Error fetching categories: $e');
      state = state.copyWith(
        issSubCount: false,
      );
    } finally {
      state = state.copyWith(
        issSubCount: false,
      );
    }
  }
}

final creatorsDashboardViewmodelProvider =
    StateNotifierProvider<CreatorsDashboardViewmodel, CreatorsDashboardState>(
        (ref) {
  final graphQLService = ref.watch(graphqlServiceProvider);
  final financeGraphQlService = ref.watch(graphqlFinanceServiceProvider);
  return CreatorsDashboardViewmodel(
    graphQLService,
    financeGraphQlService,
  )..init();
});
