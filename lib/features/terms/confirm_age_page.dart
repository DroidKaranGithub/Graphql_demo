import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/common_button.dart';
import 'package:flutter_avatar_connex/features/terms/confirm_age_viewmodel.dart';
import 'package:flutter_avatar_connex/theme/spacing.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ConfirmAgePage extends ConsumerWidget {
  const ConfirmAgePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.read(confirmAgeViewModelProvider.notifier);
    final state = ref.watch(confirmAgeViewModelProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF08021E),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF08021E),
              Color(0xFF2A0E60),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: AppSpacing.pagePadding,
            child: Column(
              children: [
                const SizedBox(height: 35),
                const Text(
                  'Welcome to\nAvatarConnex',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF9557F1),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 80),
                Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Color(0xFF9557F1)),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      'assets/images/icons/Union_18_icon.svg',
                      width: 140.7,
                      height: 140.7,
                      colorFilter: const ColorFilter.mode(
                        Color(0xFF9557F1),
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                const Text(
                  'Our content is meant for\n users age 18 and older.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'By continuing, you agree to our Terms of Use and acknowledge that you understand the Privacy Policy.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF9557F1),
                  ),
                ),
                const Spacer(),
                Row(
                  children: [
                    Expanded(
                      child: CommonButton(
                        text: 'Back',
                        onPressed: () => vm.goBack(context),
                        backgroundColor: Colors.transparent,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: CommonButton(
                        text: 'Accept',
                        onPressed: () => vm.startDescopeFlow(context),
                        backgroundColor: const Color(0xFF9557F1),
                      ),
                    ),
                  ],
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
