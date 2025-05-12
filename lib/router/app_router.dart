import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/add_credits/add_credits_page.dart';
import 'package:flutter_avatar_connex/features/add_credits/success_animation_page.dart';
import 'package:flutter_avatar_connex/features/credits_offer/credits_offer_page.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_page.dart';
import 'package:flutter_avatar_connex/features/login/login_page.dart';
import 'package:flutter_avatar_connex/features/mfa_select/mfaselect_page.dart';
import 'package:flutter_avatar_connex/features/notification_page/notification_page.dart';
import 'package:flutter_avatar_connex/features/onboarding/onboarding_page.dart';
import 'package:flutter_avatar_connex/features/otp/otp_page.dart';
import 'package:flutter_avatar_connex/features/search_page/search_page2.dart';
import 'package:flutter_avatar_connex/features/select_interests/select_interests_page.dart';
import 'package:flutter_avatar_connex/features/signup/signup_page.dart';
import 'package:flutter_avatar_connex/features/signup_success/signup_success_page.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/subscribe_chat_page.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/subscribe_chat_success_page.dart';
import 'package:flutter_avatar_connex/features/success/success_page.dart';
import 'package:flutter_avatar_connex/features/terms/confirm_age_page.dart';
import 'package:flutter_avatar_connex/features/terms/terms_of_use_page.dart';
import 'package:flutter_avatar_connex/features/upload_profile_image/upload_profile_image_page.dart';
import 'package:flutter_avatar_connex/features/verifyphone/verifyphone_page.dart';
import 'package:flutter_avatar_connex/features/welcome/welcome_page.dart';
import 'package:flutter_avatar_connex/features/welcome_descope/welcome_page.dart';
import 'package:flutter_avatar_connex/services/descope_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    // initialLocation: RoutePath.onboarding,
    initialLocation: RoutePath.dashBoard,
    redirect: (context, state) {
      final descopeService = ref.read(descopeServiceProvider);
      final isLoggedIn = descopeService.isLoggedIn;
      final currentPath = state.uri.toString();

      if (isLoggedIn && currentPath == RoutePath.onboarding) {
        return RoutePath.welcome;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: RoutePath.signupSuccess,
        builder: (context, state) => const SignupSuccessPage(),
      ),
      GoRoute(
        path: RoutePath.descope,
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: RoutePath.onboarding,
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: RoutePath.signup,
        builder: (context, state) => const SignupPage(),
      ),
      GoRoute(
        path: RoutePath.ageConfirmation,
        builder: (context, state) => const ConfirmAgePage(),
      ),
      GoRoute(
        path: RoutePath.termsOfUse,
        builder: (context, state) => const TermsOfUsePage(),
      ),
      GoRoute(
        path: RoutePath.otp,
        builder: (context, state) => const OtpPage(),
      ),
      GoRoute(
        path: RoutePath.welcome,
        builder: (context, state) => const WelcomePage(),
      ),
      GoRoute(
        path: RoutePath.login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: RoutePath.mfaSelect,
        builder: (context, state) => const MFASelectPage(),
      ),
      GoRoute(
        path: RoutePath.verifyPhone,
        builder: (context, state) => const VerifyPhonePage(),
      ),
      GoRoute(
        path: RoutePath.uploadProfileImage,
        builder: (context, state) => const UploadProfileImagePage(),
      ),
      GoRoute(
        path: RoutePath.creditsOffer,
        builder: (context, state) => const CreditsOfferPage(),
      ),
      GoRoute(
        path: RoutePath.selectInterests,
        builder: (context, state) => const SelectInterestsPage(),
      ),
      GoRoute(
        path: RoutePath.success,
        builder: (context, state) => const SuccessPage(),
      ),
      GoRoute(
        path: RoutePath.dashBoard,
        builder: (context, state) => const DashBoardPage(),
      ),
      GoRoute(
        path: RoutePath.notification,
        builder: (context, state) => const NotificationPage(),
      ),
      GoRoute(
        path: RoutePath.addCredits,
        builder: (context, state) => const AddCreditsPage(),
      ),
      GoRoute(
        path: RoutePath.paymentSuccess,
        builder: (context, state) => const SuccessAnimationPage(),
      ),
      GoRoute(
        path: RoutePath.subscribeChat,
        builder: (context, state) => const SubscribeChatPage(),
      ),
      GoRoute(
        path: RoutePath.subscribeChatSuccess,
        builder: (context, state) => const SubScribeChatSuccessAnimationPage(),
      ),
      GoRoute(
        path: RoutePath.searchPage2,
        builder: (context, state) => const SearchPage2(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Unknow Path: ${state.uri.path}'),
      ),
    ),
  );
});
