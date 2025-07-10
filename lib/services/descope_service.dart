import 'package:descope/descope.dart';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/repositories/user/user_registration_repository.dart';
import 'package:flutter_avatar_connex/repositories/user/user_registration_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class DescopeService {
  DescopeService(this._userRegistrationRepository);

  final UserRegistrationRepository _userRegistrationRepository;

  bool get isLoggedIn =>
      Descope.sessionManager.session?.refreshToken.jwt != null;

  DescopeUser? get currentUser => Descope.sessionManager.session?.user;

  Future<void> startFlow(BuildContext context) async {
    try {
      final options = DescopeFlowOptions(
        mobile: DescopeMobileFlowOptions(
          flowUrl:
              'https://auth.descope.io/login/P2uwMzPpOM1sK2VTPyaTPeWg3vom?flow=sign-up-or-in-passwords-or-social',
        ),
      );

      final authResponse = await Descope.flow.start(options);
      final session = DescopeSession.fromAuthenticationResponse(authResponse);
      debugPrint(
        'Success during Descope: ${authResponse.user.name}',
      );
      debugPrint(
        'Success during Descope: ${authResponse.isFirstAuthentication}',
      );
      debugPrint('Success during Descope flow session: ${session.sessionJwt}');
      Descope.sessionManager.manageSession(session);

      if (authResponse.isFirstAuthentication &&
          authResponse.user.email != null) {
        debugPrint(
            'New user detected, registering: ${authResponse.user.email}',);

        final registrationResult =
            await _userRegistrationRepository.registerDescopeUser(
          descopeUser: authResponse.user,
          isFirstAuthentication: authResponse.isFirstAuthentication,
          sessionJwt: session.sessionJwt,
        );

        if (registrationResult['success'] == true) {
          debugPrint(
              'User registered successfully: ${registrationResult['user']}',);
        } else {
          debugPrint('Registration failed: ${registrationResult['message']}');
        }
      }

      // TODO: need to handel regiser api failed
      if (context.mounted) {
        if (authResponse.isFirstAuthentication) {
          context.go(RoutePath.dashBoard);
        } else {
          context.go(RoutePath.dashBoard);
        }
      }
    } catch (e) {
      debugPrint('Error during Descope flow: $e');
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
        debugPrint('Failed to revoke session: $e');
      }
    }

    if (context.mounted) {
      context.go(RoutePath.onboarding);
    }
  }
}

final descopeServiceProvider = Provider<DescopeService>((ref) {
  final userRegistrationRepository =
      ref.watch(userRegistrationRepositoryProvider);
  return DescopeService(userRegistrationRepository);
});
