import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/common_button.dart';
import 'package:flutter_avatar_connex/features/terms/confirm_age_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ConfirmAgePage extends ConsumerWidget {
  const ConfirmAgePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(confirmAgeViewModelProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF08021E),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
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
        child: _buildAgeConfirmationContent(context, ref, state),
      ),
    );
  }

  Widget _buildAgeConfirmationContent(
      BuildContext context, WidgetRef ref, confirmAgeState) {
    final vm = ref.read(confirmAgeViewModelProvider.notifier);
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Welcome to',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF9557F1),
            ),
          ),
          const Text(
            'AvatarConnex',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF9557F1),
            ),
          ),
          const SizedBox(height: 40),
          Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF9557F1)),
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
          const SizedBox(height: 40),
          const Text(
            'Our content is meant for users age 18 and older.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'By continuing, you agree to our Terms of Use and acknowledge that you understand the Privacy Policy.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF9557F1),
            ),
          ),
          const Spacer(),
          Row(
            children: [
              Expanded(
                child: CommonButton(
                  text: 'Back',
                  onPressed: () => ref
                      .read(confirmAgeViewModelProvider.notifier)
                      .goBack(context),
                  backgroundColor: const Color(0xFF2A0E60),
                  isFullWidth: true,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: CommonButton(
                  text: 'Accept',
                  onPressed: () => vm.startDescopeFlow(context),
                  backgroundColor: const Color(0xFF9557F1),
                  isFullWidth: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
