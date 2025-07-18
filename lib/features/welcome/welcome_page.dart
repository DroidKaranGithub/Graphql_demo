import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/app_bar.dart';
import 'package:flutter_avatar_connex/components/common_button.dart';
import 'package:flutter_avatar_connex/components/profile_image_circle.dart';
import 'package:flutter_avatar_connex/features/welcome/welcome_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/theme/spacing.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class WelcomePage extends ConsumerWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(welcomeViewModelProvider);
    final vm = ref.read(welcomeViewModelProvider.notifier);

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
        appBar: CommonAppBar(
          onBackPressed: () {},
        ),
        body: SafeArea(
          child: Padding(
            padding: AppSpacing.pagePadding,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                Text(
                  semanticsLabel: LocalizationService.translate(
                    'welcome_back',
                  ),
                  LocalizationService.translate('welcome_back'),
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF9557F1),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 80),
                const ProfileImageCircle(
                  imagePath: 'assets/images/icons/profile_img.png',
                ),
                const Spacer(),
                CommonButton(
                  semanticsLabel: LocalizationService.translate(
                    'logout_button',
                  ),
                  text: LocalizationService.translate('logout'),
                  onPressed: () => vm.logout(context),
                  buttonKey: const Key('welcome_logout_button'),
                  backgroundColor: Colors.transparent,
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
