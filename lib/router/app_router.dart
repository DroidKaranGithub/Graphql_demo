import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/login/login_page.dart';
import 'package:flutter_avatar_connex/features/mfa_select/mfaselect_page.dart';
import 'package:flutter_avatar_connex/features/otp/otp_page.dart';
import 'package:flutter_avatar_connex/features/welcome/welcome_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/welcome',
    redirect: (context, state) {
      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const OtpPage(),
      ),
      GoRoute(
        path: '/welcome',
        builder: (context, state) => const WelcomePage(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/otp',
        builder: (context, state) => const OtpPage(),
      ),
      GoRoute(
        path: '/mfa-select',
        builder: (context, state) => const MFASelectPage(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Unknow Path: ${state.uri.path}'),
      ),
    ),
  );
});
