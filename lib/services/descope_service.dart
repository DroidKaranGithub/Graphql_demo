import 'package:descope/descope.dart';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class DescopeService {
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
      Descope.sessionManager.manageSession(session);

      if (context.mounted) {
        context.go(RoutePath.welcome);
      }
    } catch (e) {
      print('Error during Descope flow: $e');
    }
  }
}

final descopeServiceProvider = Provider<DescopeService>((ref) {
  return DescopeService();
});
