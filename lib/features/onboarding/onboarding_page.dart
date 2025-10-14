import 'dart:ui';

import 'package:descope/descope.dart';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/common_button.dart';
import 'package:flutter_avatar_connex/config/app_config.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/onboarding/onboarding_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class OnboardingPage extends ConsumerWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.read(onboardingViewModelProvider.notifier);
    final state = ref.watch(onboardingViewModelProvider);

    return Scaffold(
      body: Semantics(
        label: 'Onboarding screen background image',
        child: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                'assets/images/pictures/onboarding_background_img.jpg',
              ),
              fit: BoxFit.cover,
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: Center(
                      child: SvgPicture.asset(
                        'assets/images/Logo.svg',
                        height: 40,
                        semanticsLabel:
                            LocalizationService.translate('avatar_connex_logo'),
                        colorFilter: const ColorFilter.mode(
                          Colors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                  // Spacer to push content to the bottom part of the screen
                  const Spacer(),
                  // Main text
                  Center(
                    child: Text(
                      LocalizationService.translate(
                        'connect_with_your_favorite_creators',
                      ),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        height: 1.2,
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Sign Up button
                  CommonButton(
                    text: LocalizationService.translate('sign_up'),
                    onPressed: () => context.push(RoutePath.ageConfirmation),
                    backgroundColor: const Color(0xFF8B5CF6),
                    buttonKey: const Key('signup_button'),
                    semanticsLabel:
                        LocalizationService.translate('sign_up_btn'),
                  ),
                  const SizedBox(height: 8),
                  // Log In button
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
                      child: CommonButton(
                        text: LocalizationService.translate('log_in'),
                        onPressed: () => vm.startDescopeFlow(context),
                        // onPressed: () {
                        //   Navigator.push(context, MaterialPageRoute(
                        //     builder: (context) {
                        //     return  DescopeLoginScreen();
                        //     },
                        //   ));
                        // },
                        backgroundColor:
                            const Color(0x1AFFFFFF), // #FFFFFF1A - 10% white
                        buttonKey: const Key('login_button'),
                        semanticsLabel:
                            LocalizationService.translate('log_in_btn'),
                      ),
                    ),
                  ),

                  SizedBox(height: state.isAcceptAndContinueClicked ? 25 : 15),
                  // Spacer()
                ],
              ),
            ),
          ),
        ),
      ),

      bottomNavigationBar: state.isAcceptAndContinueClicked
          ? const SizedBox.shrink()
          : Container(
              width: MediaQuery.of(context).size.width,
              padding: const EdgeInsets.symmetric(vertical: 24),
              decoration: const BoxDecoration(
                color: Color(0xFF100430),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Cookie notice
                  Center(
                    child: Text(
                      LocalizationService.translate('use_third_party_cookies'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF9557F1), // #9557F1
                        height: 1.5,
                      ),
                    ),
                  ),

                  // Accept & Continue button
                  TextButton(
                    onPressed: () {
                      debugPrint('Accept & Continue clicked');
                      vm.acceptAndContinueClicked(isClicked: true);
                    },
                    child: Text(
                      LocalizationService.translate('accept_continue'),
                      semanticsLabel:
                          LocalizationService.translate('accept_continue_btn'),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
      // bottomSheet: Container(
      //   width: MediaQuery.of(context).size.width,
      //   padding: const EdgeInsets.symmetric(vertical: 24),
      //   decoration: const BoxDecoration(
      //     color: Color(0xFF100430),
      //   ),
      //   child: Column(
      //     mainAxisSize: MainAxisSize.min,
      //     children: [
      //       // Cookie notice
      //       Center(
      //         child: Text(
      //           LocalizationService.translate('use_third_party_cookies'),
      //           textAlign: TextAlign.center,
      //           style: const TextStyle(
      //             fontSize: 12,
      //             color: Color(0xFF9557F1), // #9557F1
      //             height: 1.5,
      //           ),
      //         ),
      //       ),

      //       // Accept & Continue button
      //       Semantics(
      //         label: LocalizationService.translate('accept_continue_btn'),
      //         child: TextButton(
      //           onPressed: () {},
      //           child: Text(
      //             LocalizationService.translate('accept_continue'),
      //             style: const TextStyle(
      //               fontSize: 14,
      //               fontWeight: FontWeight.bold,
      //               color: Colors.white,
      //             ),
      //           ),
      //         ),
      //       ),
      //     ],
      //   ),
      // ),
    );
  }
}

// class DescopeLoginScreen extends StatelessWidget {
//   const DescopeLoginScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: DescopeFlowView(
//           config: DescopeFlowConfig(
//             url: AppConfig.instance.descopeFlowUrl,
//           ),
//           callbacks: DescopeFlowCallbacks(
//             onSuccess: (authResponse) {
//               final session =
//                   DescopeSession.fromAuthenticationResponse(authResponse);

//               AppLogger.auth('Descope authentication successful');
//               AppLogger.debug('User: ${authResponse.user.name}', 'DESCOPE');
//               AppLogger.debug(
//                 'First auth: ${authResponse.isFirstAuthentication}',
//                 'DESCOPE',
//               );
//               AppLogger.debug(
//                 'Session JWT: ${session.sessionToken.jwt}',
//                 'DESCOPE',
//               );

//               // ✅ You can now navigate, store token, etc.
//               Navigator.pushReplacementNamed(context, '/home');
//             },
//             onError: (error) {
//               AppLogger.error(
//                 'Descope flow failed',
//                 'DESCOPE',
//                 error,
//               );
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text('Login failed: $error')),
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }
