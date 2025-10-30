import 'package:descope/descope.dart';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/after_login_page/after_login_page_state.dart';
import 'package:flutter_avatar_connex/features/dashboard/graphql/queries/login_user_data.graphql.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/influencer_onboarding_viewmodel.dart';
import 'package:flutter_avatar_connex/router/app_router.dart';
import 'package:flutter_avatar_connex/services/graphql_service.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class AfterLoginPageViewModel extends StateNotifier<AfterLoginPageState> {
  AfterLoginPageViewModel(
    this._graphQLService,
    this._secureStorage,
    this._ref,
  ) : super(
          const AfterLoginPageState(),
        );

  final Ref _ref;
  final GraphQLService _graphQLService;
  final SecureTokenStorageService _secureStorage;
  Future<void> init() async {
    await fetchLoginUserData();
    final fcmToken = await _secureStorage.getFcmToken();
    if (fcmToken != null) {
      final registerUserDevice =
          await _graphQLService.registerUserDeviceApiCall(
        deviceId: fcmToken,
      );
      if (registerUserDevice?.registerUserDevice.success ?? false) {
        AppLogger.auth('Device registered successfully');
      } else {
        AppLogger.error('Device Registration failed', 'DESCOPE');
      }
    }
  }

  Future<Query$Me$me?> fetchLoginUserData() async {
    try {
      AppLogger.info('Fetching login user data…', 'USER');

      final response = await _graphQLService.fetchLoginUserData();

      AppLogger.info(
        'Login user loaded (id=${response?.me?.ciamUserId ?? 'null'})',
        'USER',
      );
      state = state.copyWith(newLoginUserData: response?.me);
      debugPrint('Login user loaded ----> $response');
      return response?.me;
    } catch (e) {
      AppLogger.error('fetchLoginUserDataVM error', 'USER', e);
      ScaffoldMessenger.of(navigatorKey.currentContext!).showSnackBar(
        const SnackBar(
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 3),
          content: Text(
            'Server error, Something went wrong.',
          ),
        ),
      );
      Descope.sessionManager.clearSession();
      await _secureStorage.clearTokens();
      navigatorKey.currentContext!.go(RoutePath.onboarding);
      rethrow;
    } finally {}
  }

  Future<List<int>> fetchOnboardingProgress(
    BuildContext context, {
    required String userId,
  }) async {
    state = state.copyWith(isLoading: true);
    try {
      final resp = await _graphQLService.getOnboardingProgress(userId: userId);
      AppLogger.info('fetchOnboardingProgress response -> $resp', 'ONBOARD');
      if (resp?.getOnboardingProgress.success != true) {
        if (context.mounted) {
          if (resp?.getOnboardingProgress.message != null &&
              resp!.getOnboardingProgress.message
                  .contains('Influencer not found')) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                behavior: SnackBarBehavior.floating,
                duration: Duration(seconds: 3),
                content: Text(
                  'Influencer not found for this user ID',
                ),
              ),
            );
            context.go(RoutePath.dashBoard);
          }
        }
        throw Exception(resp?.getOnboardingProgress.message ??
            'Failed to get onboarding progress.',);
      }
      final prog = resp?.getOnboardingProgress.progress ??
          (throw Exception('Missing progress payload.'));

      final completed = prog.completedSteps;
      final pct = prog.completionPercentage.clamp(0, 100) / 100.0;
      _ref
          .read(creatorsOnboardingViewmodelProvider.notifier)
          .updateCompletedSteps(completed);

      state = state.copyWith(
        isLoading: false,
      );

      AppLogger.info(
        'Progress loaded: steps=${completed.join(", ")} '
            'pct=${(pct * 100).toStringAsFixed(0)}%',
        'ONBOARD',
      );
      state = state.copyWith(isLoading: false);
      final allDone = const {1, 2, 3, 4}.difference(completed.toSet()).isEmpty;

      if (context.mounted) {
        if (allDone) {
          context.go(RoutePath.creatorsOnDashboardPage);
        } else {
          context.go(
            RoutePath.influencerOnBoardingWelcomePage,
          );
        }
      }
      return completed;
    } catch (e) {
      AppLogger.error('fetchOnboardingProgress error ->', 'ONBOARD', e);
      state = state.copyWith(isLoading: false);
      rethrow;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }
}

final afterLoginPageViewModelProvider = StateNotifierProvider.autoDispose<
    AfterLoginPageViewModel, AfterLoginPageState>((ref) {
  final graphQLService = ref.read(graphqlServiceProvider);
  final secureStorage = ref.read(secureTokenStorageServiceProvider);
  final vm = AfterLoginPageViewModel(graphQLService, secureStorage, ref)
    ..init();
  return vm;
});
