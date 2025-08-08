import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/common_button.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/credits_offer/credits_offer_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/theme/spacing.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class CreditsOfferPage extends ConsumerWidget {
  const CreditsOfferPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final creditsOfferState = ref.watch(creditsOfferViewModelProvider);
    final viewModel = ref.read(creditsOfferViewModelProvider.notifier);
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
                const SizedBox(height: 34),

                const Text(
                  "First One's\nOn Us",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF9557F1),
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 22),

                // Subtitle
                const Text(
                  '''
Enjoy 500 free trial credits to\nget started on AvatarConnex!''',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.normal,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 90),

                // Center square container
                LayoutBuilder(
                  builder: (context, constraints) {
                    final containerWidth =
                        constraints.maxWidth - 120; // Consider padding
                    final containerHeight = constraints.maxWidth - 40;
                    return Container(
                      width: containerWidth,
                      height: containerHeight,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: const Color(0xFF9557F1),
                        ),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(7),
                          gradient: const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color.fromARGB(255, 37, 17, 75),
                              Color.fromARGB(255, 71, 51, 127),
                            ],
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Three star icons
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                  semanticsLabel: LocalizationService.translate(
                                    'credits_icon',
                                  ),
                                  'assets/images/icons/stars.svg',
                                  width: 32,
                                  height: 32,
                                  colorFilter: const ColorFilter.mode(
                                    Color(0xFF9557F1),
                                    BlendMode.srcIn,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                SvgPicture.asset(
                                  semanticsLabel: LocalizationService.translate(
                                    'credits_icon',
                                  ),
                                  'assets/images/icons/stars.svg',
                                  width: 32,
                                  height: 32,
                                  colorFilter: const ColorFilter.mode(
                                    Color(0xFF9557F1),
                                    BlendMode.srcIn,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                SvgPicture.asset(
                                  semanticsLabel: LocalizationService.translate(
                                    'credits_icon',
                                  ),
                                  'assets/images/icons/stars.svg',
                                  width: 32,
                                  height: 32,
                                  colorFilter: const ColorFilter.mode(
                                    Color(0xFF9557F1),
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 30),

                            // Credits text
                            Text(
                              '${creditsOfferState.credits} Credits',
                              style: const TextStyle(
                                fontSize: 30,
                                color: Color(0xFF9557F1),
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),

                const Spacer(),

                CommonButton(
                  semanticsLabel: LocalizationService.translate(
                    'continue_button',
                  ),
                  text: 'Continue',
                  onPressed: () {
                    if (!creditsOfferState.isLoading) {
                      viewModel.acceptCredits();
                      context.push(RoutePath.onboarding);
                    }
                  },
                  backgroundColor: const Color(0xFF9557F1),
                ),

                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
