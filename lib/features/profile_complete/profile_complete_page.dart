import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/common_button.dart';
import 'package:flutter_avatar_connex/components/progress_bar.dart';
import 'package:flutter_avatar_connex/features/profile_complete/profile_complete_state.dart';
import 'package:flutter_avatar_connex/features/profile_complete/profile_complete_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          automaticallyImplyLeading: false,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 進度條
              ProgressBar(
                currentStep: 4,
                totalSteps: 5,
                activeColor: Colors.white,
                inactiveColor: Colors.white.withOpacity(0.3),
              ),
              
              const SizedBox(height: 30),
              
              // 標題
              const Text(
                'Complete Your Profile',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF9557F1),
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 16),
              
              // 說明文字
              const Text(
                'Finish setting up your profile for use on AvatarConnex.',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.normal,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 40),
              
              // 根據當前步驟顯示不同的內容
              Expanded(
                child: _buildStepContent(context, profileCompleteState, viewModel),
              ),
              
              // 底部按鈕
              _buildBottomButtons(context, profileCompleteState, viewModel),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepContent(BuildContext context, ProfileCompleteState state, ProfileCompleteViewModel viewModel) {
    switch (state.currentStep) {
      case 1:
        return _buildSelectProfileImageStep(context, state, viewModel);
      case 2:
        return _buildCropAdjustImageStep(context, state, viewModel);
      default:
        return Container();
    }
  }

  Widget _buildSelectProfileImageStep(BuildContext context, ProfileCompleteState state, ProfileCompleteViewModel viewModel) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Profile Image',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          height: 320,
          margin: const EdgeInsets.only(bottom: 40),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.3),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 確保圖片顯示
                SvgPicture.asset(
                  'assets/images/icons/account_box.svg',
                  width: 43,
                  height: 43,
                  color: const Color(0xFF9557F1),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: 150,
                  child: CommonButton(
                    text: 'SELECT FILE',
                    onPressed: () => viewModel.goToNextStep(),
                    backgroundColor: Colors.transparent,
                    textColor: Colors.white,
                    borderRadius: 8,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCropAdjustImageStep(BuildContext context, ProfileCompleteState state, ProfileCompleteViewModel viewModel) {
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

  Widget _buildBottomButtons(BuildContext context, ProfileCompleteState state, ProfileCompleteViewModel viewModel) {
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
            textColor: Colors.white,
            borderRadius: 8,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: CommonButton(
            text: 'Continue',
            onPressed: () {
              if (state.currentStep < 2) {
                viewModel.goToNextStep();
              } else {
                // 完成設置，導航到下一個頁面
                Navigator.of(context).pop();
              }
            },
            backgroundColor: const Color(0xFF9557F1),
            textColor: Colors.white,
            borderRadius: 8,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
