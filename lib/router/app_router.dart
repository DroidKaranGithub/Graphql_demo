import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/accessibility_feedback/accessibility_feedback_page.dart';
import 'package:flutter_avatar_connex/features/account_edit_page/account_edit_page.dart';
import 'package:flutter_avatar_connex/features/account_menu_page/account_menu_page.dart';
import 'package:flutter_avatar_connex/features/account_role_page/select_account_role_page.dart';
import 'package:flutter_avatar_connex/features/add_credits/add_credits_page.dart';
import 'package:flutter_avatar_connex/features/add_credits/selected_credit_plan_with_payment_page.dart';
import 'package:flutter_avatar_connex/features/add_credits/success_animation_page.dart';
import 'package:flutter_avatar_connex/features/after_login_page/after_login_page.dart';
import 'package:flutter_avatar_connex/features/chat_experience_page/chat_experience_page.dart';
import 'package:flutter_avatar_connex/features/chat_list_page/graphql/queries/get_chat_room_list.graphql.dart';
import 'package:flutter_avatar_connex/features/chat_list_page/model/chat_data_list.dart';
import 'package:flutter_avatar_connex/features/chat_page/chat_page.dart';
import 'package:flutter_avatar_connex/features/create_my_avatar_pages/create_my_avatar_pages.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/billing_payouts_page/billing_payouts_page.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/change_account_type/change_account_type_settings.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/chat_logs/chat_logs_chat_page.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/chat_logs/chat_logs_page.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/creators_dashboard_page/creators_dashboard_page.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/engagement_page/engagement_page.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/my_account_page/my_account_page.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/my_avatars_page/my_avatars_page.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/password_settings_page/password_settings_page.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/transactions_page/transactions_list_page.dart';
import 'package:flutter_avatar_connex/features/credits_offer/credits_offer_page.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_page.dart';
import 'package:flutter_avatar_connex/features/deleted_chat_page/deleted_chats_page.dart';
import 'package:flutter_avatar_connex/features/explore_page/graphql/queries/get_influencers_list.graphql.dart';
import 'package:flutter_avatar_connex/features/favorites_page/favorites_page.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/creators_onboarding_welcome_page.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/welcome_dashboard_widgets/connect_social_network.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/welcome_dashboard_widgets/step_four/inroductory_interview_chat_page.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/welcome_dashboard_widgets/step_four/interview_completed_widget.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/welcome_dashboard_widgets/step_one/consent_video_completed.dart';
import 'package:flutter_avatar_connex/features/login/login_page.dart';
import 'package:flutter_avatar_connex/features/manage_subscription_page/graphql/queries/get_my_subscriptions.graphql.dart';
import 'package:flutter_avatar_connex/features/manage_subscription_page/manage_subscription_page.dart';
import 'package:flutter_avatar_connex/features/manage_subscription_page/subscription_page_widget/manage_subscription_user_details_page.dart';
import 'package:flutter_avatar_connex/features/mfa_select/mfaselect_page.dart';
import 'package:flutter_avatar_connex/features/my_activity_page/my_activity_page.dart';
import 'package:flutter_avatar_connex/features/my_credits/my_credits_page.dart';
import 'package:flutter_avatar_connex/features/notification_page/notification_page.dart';
import 'package:flutter_avatar_connex/features/onboarding/onboarding_page.dart';
import 'package:flutter_avatar_connex/features/otp/otp_page.dart';
import 'package:flutter_avatar_connex/features/password_update_page/password_update_page.dart';
import 'package:flutter_avatar_connex/features/payment_info_page/add_card_page.dart';
import 'package:flutter_avatar_connex/features/payment_info_page/payment_info_page.dart';
import 'package:flutter_avatar_connex/features/select_interests/select_interests_page.dart';
import 'package:flutter_avatar_connex/features/setttings_page/settings_page.dart';
import 'package:flutter_avatar_connex/features/signup/sign_up_new_page.dart';
import 'package:flutter_avatar_connex/features/signup/signup_page.dart';
import 'package:flutter_avatar_connex/features/signup_success/signup_success_page.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/creators_info_page.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/subscribe_chat_page.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/subscribe_chat_success_page.dart';
import 'package:flutter_avatar_connex/features/success/success_page.dart';
import 'package:flutter_avatar_connex/features/terms/confirm_age_page.dart';
import 'package:flutter_avatar_connex/features/terms/terms_of_use_page.dart';
import 'package:flutter_avatar_connex/features/topics_page/topics_page.dart';
import 'package:flutter_avatar_connex/features/upload_profile_image/upload_profile_image_page.dart';
import 'package:flutter_avatar_connex/features/user_looks_profile_page/users_looks_profile_page.dart';
import 'package:flutter_avatar_connex/features/verifyphone/verifyphone_page.dart';
import 'package:flutter_avatar_connex/features/video_audio_call_page/video_call_page.dart';
import 'package:flutter_avatar_connex/features/welcome/welcome_page.dart';
import 'package:flutter_avatar_connex/features/welcome_descope/welcome_page.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/services/descope_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: RoutePath.onboarding,
    // initialLocation: RoutePath.dashBoard,
    // initialLocation: RoutePath.influencerOnBoardingWelcomePage,
    // initialLocation: RoutePath.creatorsOnDashboardPage,
    redirect: (context, state) {
      final descopeService = ref.read(descopeServiceProvider);
      final isLoggedIn = descopeService.isLoggedIn;
      final currentPath = state.uri.toString();
      debugPrint('GoRouter isLoggedIn ----> $isLoggedIn');
      debugPrint('GoRouter currentPath ----> $currentPath');
      if (isLoggedIn && currentPath == RoutePath.onboarding) {
        return RoutePath.afterLoginPage; // valid
        // return RoutePath.influencerOnBoardingWelcomePage;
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
        builder: (context, state) => SubscribeChatPage(
          listData: state.extra! as Query$GetInfluencers$getInfluencers,
          // Ensure the extra is of type Influencer
        ),
      ),
      GoRoute(
        path: RoutePath.subscribeChatSuccess,
        builder: (context, state) => const SubScribeChatSuccessAnimationPage(),
      ),
      GoRoute(
        path: RoutePath.settings,
        builder: (context, state) => const SettingsPage(),
      ),
      GoRoute(
        path: RoutePath.accessibilityFeedback,
        builder: (context, state) => const AccessibilityFeedbackPage(),
      ),
      GoRoute(
        path: RoutePath.accountEditPage,
        builder: (context, state) => const AccountEditPage(),
      ),
      GoRoute(
        path: RoutePath.passwordUpdatePage,
        builder: (context, state) => const PasswordUpdatePage(),
      ),
      GoRoute(
        path: RoutePath.myActivityPage,
        builder: (context, state) => const MyActivityPage(),
      ),
      GoRoute(
        path: RoutePath.deletedChatsPage,
        builder: (context, state) => const DeletedChatsPage(),
      ),
      GoRoute(
        path: RoutePath.chatExperiencePage,
        builder: (context, state) => const ChatExperiencePage(),
      ),
      GoRoute(
        path: RoutePath.topicsPage,
        builder: (context, state) => const TopicsPage(),
      ),
      GoRoute(
        path: RoutePath.paymentInfoPage,
        builder: (context, state) => const PaymentInfoPage(),
      ),
      GoRoute(
        path: RoutePath.addCardPage,
        builder: (context, state) => const AddCardPage(),
      ),
      GoRoute(
        path: RoutePath.subscriptionPage,
        builder: (context, state) => const ManageSubscriptionPage(),
      ),
      GoRoute(
        path: RoutePath.subscriptionUserDetailsPage,
        builder: (context, state) => ManageSubscriptionUserDetailsPage(
          userData: state.extra!
              as Query$GetMySubscriptions$getMySubscriptions$subscriptions,
        ),
      ),
      GoRoute(
        path: RoutePath.influencerOnBoardingWelcomePage,
        builder: (context, state) => const CreatorsOnBoardiningWelcomePage(),
      ),
      GoRoute(
        path: RoutePath.creatorsOnDashboardPage,
        builder: (context, state) => const CreatorsDashboardPage(),
      ),
      GoRoute(
        path: RoutePath.myAvatarsPage,
        builder: (context, state) => const MyAvatarsPage(),
      ),
      GoRoute(
        path: RoutePath.transactionsListPage,
        builder: (context, state) => const TransactionsListPage(),
      ),
      GoRoute(
        path: RoutePath.engagementPage,
        builder: (context, state) => const EngagementPage(),
      ),
      GoRoute(
        path: RoutePath.chatLogsPage,
        builder: (context, state) => const ChatLogsPage(),
      ),
      GoRoute(
        path: RoutePath.introductoryInterviewchatPage,
        builder: (context, state) => const IntroductoryInterviewChatPage(),
      ),
      GoRoute(
        path: RoutePath.chatPage,
        builder: (context, state) => ChatPage(
          chatDataList: state.extra! as Query$GetMyChatrooms$getMyChatrooms,
        ),
      ),
      GoRoute(
        path: RoutePath.videoCallPage,
        builder: (context, state) => VidoeCallPage(
          chatDataList: state.extra! as ChatDataList,
        ),
      ),
      GoRoute(
        path: RoutePath.usersLooksProfilePage,
        builder: (context, state) => UsersLooksProfile(
          chatDataList: state.extra! as ChatDataList,
        ),
      ),
      GoRoute(
        path: RoutePath.myAccountPage,
        builder: (context, state) => const MyAccountPage(),
      ),
      GoRoute(
        path: RoutePath.passwordSettingsPage,
        builder: (context, state) => const PasswordSettingsPage(),
      ),
      GoRoute(
        path: RoutePath.billingPayoutsPage,
        builder: (context, state) => const BillingAndPayoutsPage(),
      ),
      GoRoute(
        path: RoutePath.accountMenuPage,
        builder: (context, state) => const AccountMenuPage(),
      ),
      GoRoute(
        path: RoutePath.createMyAvatarPages,
        builder: (context, state) => const CreateMyAvatarPage(),
      ),
      GoRoute(
        path: RoutePath.chatLogsChatPage,
        builder: (context, state) => ChatLogsChatPage(
          chatDataList: state.extra! as ChatDataList,
        ),
      ),
      GoRoute(
        path: RoutePath.favoritesPage,
        builder: (context, state) => const FavoritesPage(),
      ),
      GoRoute(
        path: RoutePath.interviewCompletedPage,
        builder: (context, state) => const InterviewCompletedWidget(),
      ),
      GoRoute(
        path: RoutePath.selectAccountRolePage,
        builder: (context, state) => const SelectAccountRolePage(),
      ),
      GoRoute(
        path: RoutePath.creatorsInfoPage,
        builder: (context, state) => CreatorsInfoPage(
          listData: state.extra!
              as Query$GetInfluencers$getInfluencers, // Ensure the extra is of type Influencer
        ),
      ),
      GoRoute(
        path: RoutePath.interviewSuccess,
        builder: (context, state) => const InterviewCompletedWidget(),
      ),
      GoRoute(
        path: RoutePath.selectedCreditPlanWithPaymentMethodPage,
        builder: (context, state) =>
            const SelectedCreditPlanWithPaymentMethodPage(),
      ),
      GoRoute(
        path: RoutePath.myCreditPage,
        builder: (context, state) => const MyCreditsPage(),
      ),
      GoRoute(
        path: RoutePath.connectSocialNetworkPage,
        builder: (context, state) => const ConnectSocialNetworkPage(),
      ),
      GoRoute(
        path: RoutePath.signUpNewPage,
        builder: (context, state) => const SignUpNewPage(),
      ),
      GoRoute(
        path: RoutePath.afterLoginPage,
        builder: (context, state) => const AfterLoginPage(),
      ),
      GoRoute(
        path: RoutePath.consentVideoCompletedPage,
        builder: (context, state) => const ConsentVideoCompleted(),
      ),
      GoRoute(
        path: RoutePath.changeAccountTypeInfluencerPage,
        builder: (context, state) => const ChangeAccountTypeSettings(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text(
            semanticsLabel: LocalizationService.translate(
              'unknow_path',
            ),
            '${LocalizationService.translate(
              'unknow_path',
            )} ${state.uri.path}'),
      ),
    ),
  );
});
