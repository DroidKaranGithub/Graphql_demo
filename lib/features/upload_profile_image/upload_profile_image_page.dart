import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/navigation_buttons.dart';
import 'package:flutter_avatar_connex/components/profile_image_circle.dart';
import 'package:flutter_avatar_connex/components/progress_bar.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/upload_profile_image/select_profile_image_card.dart';
import 'package:flutter_avatar_connex/features/upload_profile_image/upload_profile_image_helper.dart';
import 'package:flutter_avatar_connex/features/upload_profile_image/upload_profile_image_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/theme/spacing.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class UploadProfileImagePage extends ConsumerWidget {
  const UploadProfileImagePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(uploadProfileImageViewModelProvider);
    final viewModel = ref.read(uploadProfileImageViewModelProvider.notifier);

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
                Text(
                  semanticsLabel: LocalizationService.translate(
                    'complete_your_profile',
                  ),
                  LocalizationService.translate(
                    'complete_your_profile',
                  ),
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF9557F1),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  semanticsLabel: LocalizationService.translate(
                    'finish_setting_up_your_profile_for_use_on_avatarConnex',
                  ),
                  LocalizationService.translate(
                    'finish_setting_up_your_profile_for_use_on_avatarConnex',
                  ),
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.normal,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 60),
                if (state.selectedImagePath != null)
                  ProfileImageCircle(imagePath: state.selectedImagePath)
                else
                  SelectProfileImageCard(
                    onSelectFilePressed: () async {
                      final source = await showPickImageSheet(context);
                      if (source != null && context.mounted) {
                        await viewModel.pickImage(source, context);
                      }
                    },
                  ),
                const Spacer(),
                NavigationButtons(
                  onBack: () {
                    if (state.currentStep > 1) {
                      viewModel.goToPreviousStep();
                    } else {
                      Navigator.of(context).pop();
                    }
                  },
                  onNext: () {
                    context.push(RoutePath.selectInterests);
                  },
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
