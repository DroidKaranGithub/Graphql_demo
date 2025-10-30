import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/create_my_avatar_pages/widgets/custom_text_field.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/influencer_onboarding_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_avatar_connex/widgets/loading_overlay.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SubscriptionPricing extends ConsumerStatefulWidget {
  const SubscriptionPricing({super.key});

  @override
  ConsumerState<SubscriptionPricing> createState() =>
      _SubscriptionPricingState();
}

class _SubscriptionPricingState extends ConsumerState<SubscriptionPricing> {
  @override
  Widget build(BuildContext context) {
    final vm = ref.watch(creatorsOnboardingViewmodelProvider.notifier);
    final state = ref.watch(creatorsOnboardingViewmodelProvider);

    return Stack(
      children: [
        AbsorbPointer(
          absorbing: state.isLoading,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    vm
                        // ..goToMainStep(3)
                        .previousSubStep(3);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.arrow_back_rounded,
                            color: ColorConst.labelColor,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Text(
                            'Back to Setup',
                            style: size14W400(
                              textColor: ColorConst.labelColor,
                              lineHeight: 1.29,
                              letterSpacing: 0.28,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Text(
                  semanticsLabel: LocalizationService.translate(
                    'set_up_subscription_pricing',
                  ),
                  LocalizationService.translate(
                    'set_up_subscription_pricing',
                  ),
                  style: size14W700(
                    lineHeight: 1.29,
                    textColor: Colors.white,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  semanticsLabel: LocalizationService.translate(
                    'define_the_pricing_your_customers',
                  ),
                  LocalizationService.translate(
                    'define_the_pricing_your_customers',
                  ),
                  style: size14W400(
                    lineHeight: 1.29,
                    textColor: Colors.white,
                    letterSpacing: 0.42,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: ColorConst.cardBgColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        semanticsLabel: LocalizationService.translate(
                          'subscription_pricing',
                        ),
                        LocalizationService.translate(
                          'subscription_pricing',
                        ),
                        style: size18W700(
                          textColor: Colors.white,
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Text(
                        semanticsLabel: LocalizationService.translate(
                          'subscribers_pay',
                        ),
                        LocalizationService.translate(
                          'subscribers_pay',
                        ),
                        style: size14W400(
                          textColor: Colors.white,
                          lineHeight: 1.29,
                          letterSpacing: 0.28,
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      CustomTextField(
                        hintText: 'Response',
                        controller: vm.subscriberController,
                        focusNode: vm.subscriberFocusNode,
                        maxLines: 1,
                        minLines: 1,
                        suffixText: 'Per Month',
                        onChanged: (text) {},
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      // GestureDetector(
                      //   behavior: HitTestBehavior.translucent,
                      //   onTap: () async {
                      //     try {
                      //       final res = await vm.createSubscriptionPlan();
                      //       ScaffoldMessenger.of(context).showSnackBar(
                      //         SnackBar(
                      //             content:
                      //                 Text(res['message']?.toString()
                      //?? 'Success'),),
                      //       );
                      //     } catch (e) {
                      //       ScaffoldMessenger.of(context).showSnackBar(
                      //         SnackBar(content: Text(e.toString())),
                      //       );
                      //     }
                      //   },
                      //   child: Container(
                      //     width: double.infinity,
                      //     height: 50,
                      //     decoration: BoxDecoration(
                      //       color: ColorConst.btnBgColor,
                      //       borderRadius: BorderRadius.circular(8),
                      //       gradient: const LinearGradient(
                      //         colors: [
                      //           ColorConst.gradientColor1,
                      //           ColorConst.gradientColor2,
                      //         ],
                      //       ),
                      //     ),
                      //     child: Center(
                      //       child: Text(
                      //         semanticsLabel: LocalizationService.translate(
                      //           'save_continue',
                      //         ),
                      //         LocalizationService.translate(
                      //           'save_continue',
                      //         ),
                      //         style: size18W700(
                      //           textColor: Colors.white,
                      //         ),
                      //       ),
                      //     ),
                      //   ),
                      // ),

                      ValueListenableBuilder<TextEditingValue>(
                        valueListenable: vm.subscriberController,
                        builder: (context, value, _) {
                          final hasPrice = value.text.trim().isNotEmpty;
                          final enabled = hasPrice && !state.isLoading;

                          return Semantics(
                            button: true,
                            enabled: enabled,
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: enabled
                                  ? () async {
                                      try {
                                        final res =
                                            await vm.createSubscriptionPlan();
                                        if (context.mounted) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              behavior:
                                                  SnackBarBehavior.floating,
                                              content: Text(
                                                res.createInfluencerSubscriptionPlan
                                                    .message,
                                              ),
                                            ),
                                          );
                                        }
                                      } catch (e) {
                                        if (context.mounted) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              behavior:
                                                  SnackBarBehavior.floating,
                                              content: Text(e.toString()),
                                            ),
                                          );
                                        }
                                      }
                                    }
                                  : null,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 150),
                                width: double.infinity,
                                height: 50,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  gradient: enabled
                                      ? const LinearGradient(
                                          colors: [
                                            ColorConst.gradientColor1,
                                            ColorConst.gradientColor2,
                                          ],
                                        )
                                      : null,
                                  color: enabled
                                      ? null
                                      : ColorConst.btnBgColor
                                          .withValues(alpha: 0.35),
                                ),
                                child: Center(
                                  child: Text(
                                    LocalizationService.translate(
                                      'save_continue',
                                    ),
                                    semanticsLabel:
                                        LocalizationService.translate(
                                      'save_continue',
                                    ),
                                    style: size18W700(
                                      textColor: enabled
                                          ? Colors.white
                                          : Colors.white.withValues(alpha: 0.5),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: () {},
                        child: Container(
                          width: double.infinity,
                          height: 50,
                          decoration: BoxDecoration(
                            color: ColorConst.btnBgColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              semanticsLabel: LocalizationService.translate(
                                'cancle',
                              ),
                              LocalizationService.translate(
                                'cancle',
                              ),
                              style: size18W700(
                                textColor: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        if (state.isLoading) const LoadingOverlay(),
      ],
    );
  }
}
