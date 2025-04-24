import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_avatar_connex/components/progress_bar.dart';
import 'package:flutter_avatar_connex/components/common_button.dart';
import 'package:flutter_avatar_connex/features/select_interests/select_interests_viewmodel.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class SelectInterestsPage extends ConsumerWidget {
  const SelectInterestsPage({super.key});

  // 定義所有興趣選項
  static const List<Map<String, String>> interests = [
    {'name': 'ART & CULTURE', 'icon': 'assets/images/icons/art&culture.svg'},
    {'name': 'BOOKS', 'icon': 'assets/images/icons/book_5.svg'},
    {'name': 'COOKING', 'icon': 'assets/images/icons/cooking.svg'},
    {'name': 'DANCING', 'icon': 'assets/images/icons/dancing.svg'},
    {'name': 'FITNESS', 'icon': 'assets/images/icons/fitness.svg'},
    {'name': 'HEALTH', 'icon': 'assets/images/icons/health.svg'},
    {'name': 'HOME', 'icon': 'assets/images/icons/home.svg'},
    {'name': 'LIFESTYLE', 'icon': 'assets/images/icons/lifestyle.svg'},
    {'name': 'MUSIC', 'icon': 'assets/images/icons/music_note.svg'},
    {'name': 'PHOTOGRAPHY', 'icon': 'assets/images/icons/photography.svg'},
    {'name': 'SCIENCE', 'icon': 'assets/images/icons/science.svg'},
    {'name': 'SPORTS', 'icon': 'assets/images/icons/sports.svg'},
  ];

  // 興趣選項按鈕佈局
  Widget _buildInterestButtons() {
    return Consumer(builder: (context, ref, _) {
      final state = ref.watch(selectInterestsViewModelProvider);

      return Wrap(
        spacing: 8,
        runSpacing: 10,
        alignment: WrapAlignment.center,
        children: interests.map((interest) {
          final isSelected = state.isInterestSelected(interest['name']!);

          return IntrinsicWidth(
            child: GestureDetector(
              onTap: () {
                ref
                    .read(selectInterestsViewModelProvider.notifier)
                    .toggleInterest(interest['name']!);
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFF9457F1).withOpacity(0.2)
                      : Colors.white.withOpacity(0.1),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF9457F1)
                        : Colors.white.withOpacity(0.3),
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(
                      interest['icon']!,
                      width: 15,
                      height: 15,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      interest['name']!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      );
    });
  }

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
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 60),
              // 進度條
              const ProgressBar(
                currentStep: 5,
                totalSteps: 5,
                activeColor: Colors.white,
                height: 4.0,
                spacing: 4.0,
              ),
              const SizedBox(height: 40),
              // 頁面標題
              const Center(
                child: Text(
                  'Select Your Interests',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF9457F1),
                  ),
                  key: Key('select_interests_title'),
                ),
              ),
              const SizedBox(height: 16),
              // 副標題
              const Center(
                child: Text(
                  'Personalize your experience\nwith featured creators that\nyou\'ll enjoy.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              // 興趣選項按鈕
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(10, 30, 10, 0),
                    child: _buildInterestButtons(),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              // 底部按鈕
              Row(
                children: [
                  // Back 按鈕
                  Expanded(
                    child: CommonButton(
                      text: 'Back',
                      backgroundColor: const Color(0xFF1A1035),
                      onPressed: () {
                        // 返回上一頁
                      },
                      buttonKey: const Key('back_button'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Continue 按鈕
                  Expanded(
                    child: Consumer(builder: (context, ref, _) {
                      final state = ref.watch(selectInterestsViewModelProvider);
                      final canContinue = state.selectedInterests.isNotEmpty;

                      return CommonButton(
                        text: 'Continue',
                        backgroundColor: canContinue
                            ? const Color(0xFF9457F1)
                            : const Color(0xFF1A1035),
                        onPressed: () {
                          if (canContinue) {
                            context.push(RoutePath.success);
                          }
                        },
                        buttonKey: const Key('continue_button'),
                      );
                    }),
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
