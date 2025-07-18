import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/common_button.dart';
import 'package:flutter_avatar_connex/components/progress_bar.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/theme/spacing.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class SignupSuccessPage extends ConsumerWidget {
  const SignupSuccessPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0A0118),
            Color(0xFF2A0E60),
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Padding(
          padding: AppSpacing.pagePadding,
          child: Column(
            children: [
              const SizedBox(height: 60),
              // Progress bar
              const ProgressBar(
                currentStep: 5,
                totalSteps: 5,
              ),
              const SizedBox(height: 30),
              // Page title
              Text(
                LocalizationService.translate('all_set_up'),
                key: const Key('signup_success_title'),
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF9457F1),
                ),
              ),
              const SizedBox(height: 110),
              // Check circle icon
              SizedBox(
                width: 190,
                height: 190,
                child: SvgPicture.asset(
                  semanticsLabel: LocalizationService.translate(
                    'check_circle_icon',
                  ),
                  'assets/images/icons/check_circle.svg',
                ),
              ),
              const SizedBox(height: 10),
              // Welcome text
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  LocalizationService.translate('sign_up_success_text'),
                  key: const Key('signup_success_text'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    height: 1.6,
                  ),
                ),
              ),
              const Spacer(),
              // Buttons
              Row(
                children: [
                  // Back button
                  Expanded(
                    child: CommonButton(
                      semanticsLabel: LocalizationService.translate(
                        'back_button',
                      ),
                      text: LocalizationService.translate('back'),
                      backgroundColor: Colors.transparent,
                      onPressed: () {
                        // Go back to previous page
                        Navigator.pop(context);
                      },
                      buttonKey: const Key('back_button'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Continue button
                  Expanded(
                    child: CommonButton(
                      semanticsLabel: LocalizationService.translate(
                        'continue_button',
                      ),
                      text: LocalizationService.translate('continue'),
                      backgroundColor: const Color(0xFF9457F1),
                      onPressed: () {
                        context.push(RoutePath.creditsOffer);
                      },
                      buttonKey: const Key('continue_button'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
