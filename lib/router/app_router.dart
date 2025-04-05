import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/otp/otp_page.dart';
import 'package:flutter_avatar_connex/features/login/login_page.dart';
import 'package:flutter_avatar_connex/features/template/template_page.dart';
import 'package:flutter_avatar_connex/features/welcome/welcome_page.dart';
import 'package:flutter_avatar_connex/features/welcome_descope/welcome_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/login-page',
    redirect: (context, state) {
      return null;
    },
    routes: [
      GoRoute(
        path: '/welcome',
        builder: (context, state) => const WelcomePage(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => const OtpPage(),
      ),
      GoRoute(
        path: '/login-page',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/template',
        builder: (context, state) => const TemplatePage(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const WelcomeScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Unknow Path: ${state.uri.path}'),
      ),
    ),
  );
});
