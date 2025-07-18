import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/common_button.dart';
import 'package:flutter_avatar_connex/components/progress_bar.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/select_interests/select_interests_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/theme/spacing.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class SelectInterestsPage extends ConsumerWidget {
  const SelectInterestsPage({super.key});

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

  Widget _buildInterestButtons() {
    return Consumer(
      builder: (context, ref, _) {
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
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0x33341674)
                        : const Color(0x1AFFFFFF),
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFF9457F1)
                          : const Color(0x4DFFFFFF),
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        interest['icon']!,
                        width: 20,
                        height: 20,
                      ),
                      const SizedBox(width: 16),
                      Text(
                        interest['name']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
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
          padding: AppSpacing.pagePadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 60),
              const ProgressBar(
                currentStep: 5,
                totalSteps: 5,
              ),
              const SizedBox(height: 30),
              // Page title
              Center(
                child: Text(
                  LocalizationService.translate('select_your_interest'),
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF9457F1),
                  ),
                  key: const Key('select_interests_title'),
                ),
              ),
              const SizedBox(height: 22),
              // Subtitle
              Center(
                child: Text(
                  LocalizationService.translate('select_interest_subtitle'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    height: 1.7,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(10, 30, 10, 0),
                    child: _buildInterestButtons(),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Row(
                children: [
                  Expanded(
                    child: CommonButton(
                      semanticsLabel: LocalizationService.translate(
                        'back_button',
                      ),
                      text: LocalizationService.translate('back'),
                      backgroundColor: Colors.transparent,
                      onPressed: () {},
                      buttonKey: const Key('back_button'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Consumer(
                      builder: (context, ref, _) {
                        final state =
                            ref.watch(selectInterestsViewModelProvider);
                        final canContinue = state.selectedInterests.isNotEmpty;

                        return CommonButton(
                           semanticsLabel: LocalizationService.translate(
                        'continue_button',
                      ),
                          text: LocalizationService.translate('continue'),
                          backgroundColor: canContinue
                              ? const Color(0xFF9457F1)
                              : const Color(0xFF1A1035),
                          onPressed: () {
                            if (canContinue) {
                              context.push(RoutePath.signupSuccess);
                            }
                          },
                          buttonKey: const Key('continue_button'),
                        );
                      },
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
