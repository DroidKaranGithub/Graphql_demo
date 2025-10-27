import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/creators_dashboard_page/creators_dashboard_state.dart';
import 'package:flutter_avatar_connex/features/dashboard/graphql/queries/login_user_data.graphql.dart';
import 'package:flutter_avatar_connex/services/graphql_finance_service.dart';
import 'package:flutter_avatar_connex/services/graphql_service.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CreatorsDashboardViewmodel extends StateNotifier<CreatorsDashboardState> {
  CreatorsDashboardViewmodel(
    this._graphQLService,
    this._graphQLFinanceService,
    this._secureStorageService,
  ) : super(const CreatorsDashboardState());

  final GraphQLService _graphQLService;
  final GraphQlFinanceService _graphQLFinanceService;
  final SecureTokenStorageService _secureStorageService;

  void toggleUpDown() {
    state = state.copyWith(
      isToggleUp: !state.isToggleUp,
    );
  }

  Future<void> init() async {
    final loginUserData = await _secureStorageService.getUserData();
    state = state.copyWith(loginUserData: loginUserData);
    debugPrint('VIEWMODELLLL -> $loginUserData');
    if (loginUserData?.influencerId != null) {
      await callDashboardApis();
    } else {
      await fetchLoginUserData();
    }
  }

  Future<Query$Me$me?> fetchLoginUserData() async {
    state = state.copyWith(isLoading: true);
    try {
      AppLogger.info('Fetching login user data…', 'USER');

      final response = await _graphQLService.fetchLoginUserData();

      AppLogger.info(
        'Login user loaded (id=${response?.me?.ciamUserId ?? 'null'})',
        'USER',
      );
      state = state.copyWith(loginUserData: response?.me, isLoading: false);
      debugPrint('VIEWMODELLLL Login user loaded ----> $response');
      if (response?.me?.influencerId != null) {
        await callDashboardApis();
      }
      return response?.me;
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
        state.loginUserData?.influencerId ?? '0',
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
        influencerId,
      );
      AppLogger.info(
        'Total Subscribers Count: $response',
        'FINANCE',
      );
      final subCount = response['data']['getSubscriberCountAcrossAllPlans']
          ['totalSubscribers'] as int;

      state = state.copyWith(
        totalSubscribers: subCount,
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
  final graphQLService = ref.read(graphqlServiceProvider);
  final financeGraphQlService = ref.read(graphqlFinanceServiceProvider);
  final secureStorageService = ref.read(secureTokenStorageServiceProvider);
  return CreatorsDashboardViewmodel(
    graphQLService,
    financeGraphQlService,
    secureStorageService,
  )..init();
});



// -> List of apis for influencer dashboard
 
// -> getSubscriberCountAcrossAllPlans
// -> getProratedEarnings
// -> getUserAvatars
// -> For interaction they not provide any api
// for now
