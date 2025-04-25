import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/common_button.dart';
import 'package:flutter_avatar_connex/components/progress_bar.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/profile_complete/profile_complete_state.dart';
import 'package:flutter_avatar_connex/features/profile_complete/profile_complete_viewmodel.dart';
import 'package:flutter_avatar_connex/theme/spacing.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class ProfileCompletePage extends ConsumerWidget {
  const ProfileCompletePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileCompleteState = ref.watch(profileCompleteViewModelProvider);
    final viewModel = ref.read(profileCompleteViewModelProvider.notifier);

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
        body: SafeArea(
          child: Padding(
            padding: AppSpacing.pagePadding,
            child: Column(
              children: [
                const ProgressBar(
                  currentStep: 4,
                  totalSteps: 5,
                ),
                const SizedBox(height: 30),
                const Text(
                  'Complete Your Profile',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF9557F1),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Finish setting up your profile for use on AvatarConnex.',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.normal,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 60),
                Expanded(
                  child: _buildStepContent(
                      context, profileCompleteState, viewModel),
                ),
                _buildBottomButtons(context, profileCompleteState, viewModel),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStepContent(BuildContext context, ProfileCompleteState state,
      ProfileCompleteViewModel viewModel) {
    switch (state.currentStep) {
      case 1:
        return _buildSelectProfileImageStep(context, state, viewModel);
      case 2:
        return _buildCropAdjustImageStep(context, state, viewModel);
      default:
        return Container();
    }
  }

  Widget _buildSelectProfileImageStep(
    BuildContext context,
    ProfileCompleteState state,
    ProfileCompleteViewModel viewModel,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Profile Image',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 320,
          margin: const EdgeInsets.only(bottom: 40),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: const Color(0x4DFFFFFF), // 白色透明虛線
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset('assets/images/icons/account_box.svg'),
                const SizedBox(height: 30),
                SizedBox(
                  width: 150,
                  height: 44,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0x40FFFFFF)), // 半透明白
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () => viewModel.goToNextStep(),
                    child: const Text(
                      'SELECT FILE',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCropAdjustImageStep(BuildContext context,
      ProfileCompleteState state, ProfileCompleteViewModel viewModel) {
    return Column(
      children: [
        const SizedBox(height: 20),
        Image.asset(
          'assets/images/icons/profile_img.png',
          width: 244,
          height: 244,
          fit: BoxFit.contain,
        ),
        const Spacer(),
      ],
    );
  }

  Widget _buildBottomButtons(BuildContext context, ProfileCompleteState state,
      ProfileCompleteViewModel viewModel) {
    return Row(
      children: [
        Expanded(
          child: CommonButton(
            text: 'Back',
            onPressed: () {
              if (state.currentStep > 1) {
                viewModel.goToPreviousStep();
              } else {
                Navigator.of(context).pop();
              }
            },
            backgroundColor: Colors.transparent,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: CommonButton(
            text: 'Continue',
            onPressed: () {
              context.push(RoutePath.selectInterests);
            },
            backgroundColor: const Color(0xFF9557F1),
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
