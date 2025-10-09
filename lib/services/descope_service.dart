import 'package:descope/descope.dart';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/config/app_config.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/provider/user_provider.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/repositories/user/user_registration_repository.dart';
import 'package:flutter_avatar_connex/repositories/user/user_registration_repository_impl.dart';
import 'package:flutter_avatar_connex/services/graphql_service.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class DescopeService {
  DescopeService(
    this._userRegistrationRepository,
    this._tokenStorage,
    this._graphQLService,
    this._ref,
  );

  final UserRegistrationRepository _userRegistrationRepository;
  final SecureTokenStorageService _tokenStorage;
  final GraphQLService _graphQLService;
  final Ref _ref;

  bool get isLoggedIn =>
      Descope.sessionManager.session?.refreshToken.jwt != null;

  DescopeUser? get currentUser => Descope.sessionManager.session?.user;

  Future<void> startFlow(BuildContext context) async {
    try {
      // Check if Descope is properly configured
      if (AppConfig.instance.descopeProjectId.isEmpty ||
          AppConfig.instance.descopeFlowUrl.isEmpty) {
        debugPrint('Error: Descope configuration is missing');
        debugPrint('Project ID: ${AppConfig.instance.descopeProjectId}');
        debugPrint('Flow URL: ${AppConfig.instance.descopeFlowUrl}');

        if (context.mounted) {
          await showDialog<void>(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Configuration Error'),
              content: const Text(
                'Descope authentication is not configured. '
                'Please set DESCOPE_PROJECT_ID and DESCOPE_FLOW_URL '
                'environment variables.',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('OK'),
                ),
              ],
            ),
          );
        }
        return;
      }

      final options = DescopeFlowOptions(
        mobile: DescopeMobileFlowOptions(
          flowUrl: AppConfig.instance.descopeFlowUrl,
        ),
      );

      final authResponse = await Descope.flow.start(options);
      final session = DescopeSession.fromAuthenticationResponse(authResponse);
      AppLogger.auth('Descope authentication successful');
      AppLogger.debug('User: ${authResponse.user.name}', 'DESCOPE');
      AppLogger.debug(
        'First auth: ${authResponse.isFirstAuthentication}',
        'DESCOPE',
      );
      AppLogger.debug(
        'First auth: ${authResponse.sessionToken.jwt}',
        'DESCOPE',
      );
      await _tokenStorage.storeToken(
        accessToken: session.sessionJwt,
        refreshToken: session.refreshJwt,
      );
      AppLogger.sensitive('Session JWT received and stored', 'DESCOPE');

      // Verify token is stored before proceeding
      final storedToken = await _tokenStorage.getAccessToken();
      if (storedToken == null) {
        AppLogger.error('Token storage verification failed', 'DESCOPE');
        throw Exception('Failed to store authentication token');
      }
      AppLogger.debug('Token storage verified successfully', 'DESCOPE');

      Descope.sessionManager.manageSession(session);

      if (authResponse.isFirstAuthentication &&
          authResponse.user.email != null) {
        AppLogger.auth(
          'New user detected, starting registration $authResponse',
        );
        if (context.mounted) {
          context.go(RoutePath.signUpNewPage);
        }
        return;
        // final registrationResult =
        //     await _userRegistrationRepository.registerDescopeUser(
        //   descopeUser: authResponse.user,
        //   isFirstAuthentication: authResponse.isFirstAuthentication,
        //   sessionJwt: session.sessionJwt,
        // );

        // if (registrationResult['success'] == true) {
        //   AppLogger.auth('User registered successfully');
        // } else {
        //   AppLogger.error('Registration failed', 'DESCOPE');
        // }
      }
      final fcmToken = await _tokenStorage.getFcmToken();

      if (fcmToken != null) {
        await _graphQLService.registerUserDeviceApiCall(
          deviceId: fcmToken,
        );
      }

      // (auth): Handle registration API failure
      if (context.mounted) {
        context.go(RoutePath.afterLoginPage);
      }
    } catch (e) {
      AppLogger.error('Descope flow error', 'DESCOPE', e);
    }
  }

  Future<void> logout(BuildContext context) async {
    final refreshJwt = Descope.sessionManager.session?.refreshToken.jwt;

    if (refreshJwt != null) {
      Descope.sessionManager.clearSession();
      try {
        await Descope.auth
            .revokeSessions(RevokeType.currentSession, refreshJwt);
      } catch (e) {
        AppLogger.error('Failed to revoke session', 'DESCOPE', e);
      }
    }

    // Clear stored tokens on logout
    await _tokenStorage.clearTokens();
    // ✅ Clear user provider state
    _ref.read(userProvider.notifier).clearUser();
    // (Optional) dispose provider cache if you use autoDispose
    _ref.invalidate(userProvider);
    if (context.mounted) {
      context.go(RoutePath.onboarding);
    }
  }

  Future<void> changePassword(
    BuildContext context,
    String oldPassword,
    String newPassword,
  ) async {
    final refreshJwt = Descope.sessionManager.session?.refreshToken.jwt;
    final emailId = Descope.sessionManager.session?.user.email;

    if (refreshJwt != null) {
      try {
        await Descope.password.update(
          loginId: emailId!,
          newPassword: newPassword,
          refreshJwt: refreshJwt,
        );

        AppLogger.info(
          'CHANGE PASSWORD DESCOPE SERVIEW->',
        );
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              behavior: SnackBarBehavior.floating,
              duration: const Duration(
                seconds: 2,
              ),
              content: Text(
                LocalizationService.translate(
                  'password_updated_successfully_login_again',
                ),
              ),
              backgroundColor: Colors.green,
            ),
          );
          await logout(context);
        }
      } catch (e, st) {
        AppLogger.error(
          'Failed to change password',
          'DESCOPE $st',
          e,
        );
        rethrow;
      }
    }

    // Clear stored tokens on logout
    await _tokenStorage.clearTokens();

    if (context.mounted) {
      context.go(RoutePath.onboarding);
    }
  }
}

final descopeServiceProvider = Provider<DescopeService>((ref) {
  final userRegistrationRepository =
      ref.read(userRegistrationRepositoryProvider);
  final tokenStorage = ref.read(secureTokenStorageServiceProvider);
  final graphQlService = ref.read(
    graphqlServiceProvider,
  );
  return DescopeService(
    userRegistrationRepository,
    tokenStorage,
    graphQlService,
    ref,
  );
});
