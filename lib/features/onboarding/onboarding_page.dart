import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/common_button.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/onboarding/onboarding_viewmodel.dart';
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
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
                'assets/images/pictures/onboarding_background_img.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Logo at the top
                Padding(
                  padding: const EdgeInsets.only(top: 20.0),
                  child: Center(
                    child: SvgPicture.asset(
                      'assets/images/Logo.svg',
                      height: 40,
                      colorFilter:
                          const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                    ),
                  ),
                ),

                // Spacer to push content to the bottom part of the screen
                const Spacer(),

                // Main text
                const Center(
                  child: Text(
                    'Connect with your\nfavorite creators.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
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
                  text: 'Sign Up',
                  onPressed: () => context.push(RoutePath.ageConfirmation),
                  backgroundColor: const Color(0xFF8B5CF6),
                  buttonKey: const Key('signup_button'),
                ),

                const SizedBox(height: 8),
                // Log In button
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
                    child: CommonButton(
                      text: 'Log In',
                      onPressed: () => vm.startDescopeFlow(context),
                      backgroundColor:
                          const Color(0x1AFFFFFF), // #FFFFFF1A - 10% white
                      buttonKey: const Key('login_button'),
                    ),
                  ),
                ),

                const SizedBox(height: 125),
              ],
            ),
          ),
        ),
      ),
      bottomSheet: Container(
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.symmetric(vertical: 24.0),
        decoration: const BoxDecoration(
          color: Color(0xFF100430),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Cookie notice
            const Center(
              child: Text(
                'We use third-party cookies to personalize\nyour site experience.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: const Color(0xFF9557F1), // #9557F1
                  height: 1.5,
                ),
              ),
            ),

            // Accept & Continue button
            TextButton(
              onPressed: () {},
              child: const Text(
                'Accept & Continue',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
