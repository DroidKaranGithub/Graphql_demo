import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/influencer_onboarding_viewmodel.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/welcome_dashboard_widgets/gradient_border_text_field.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PersonalityQuestionnairedWidget extends ConsumerStatefulWidget {
  const PersonalityQuestionnairedWidget({super.key});

  @override
  ConsumerState<PersonalityQuestionnairedWidget> createState() =>
      _PersonalityQuestionnairedWidgetState();
}

class _PersonalityQuestionnairedWidgetState
    extends ConsumerState<PersonalityQuestionnairedWidget> {
  // Build progress indicator
  // Widget _buildProgressIndicator(bool isCompleted) {
  //   return Expanded(
  //     child: Container(
  //       height: 5,
  //       decoration: BoxDecoration(
  //         color:
  //             isCompleted ? Colors.white : Colors.white.withValues(alpha: 0.5),
  //         borderRadius: const BorderRadius.all(
  //           Radius.circular(12),
  //         ),
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    final vm = ref.watch(creatorsOnboardingViewmodelProvider.notifier);
    final state = ref.watch(creatorsOnboardingViewmodelProvider);
    return Stack(
      children: [
        AbsorbPointer(
          absorbing: state.isLoading,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    vm
                      ..resetStepThree()
                      ..goToMainStep(0);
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
                // const SizedBox(
                //   height: 10,
                // ),
                // Padding(
                //   padding: const EdgeInsets.symmetric(
                //     horizontal: 2,
                //   ),
                //   child: Row(
                //     children: [
                //       // First progress indicator
                //       _buildProgressIndicator(vm.controller1.text
                // .isNotEmpty),
                //       const SizedBox(width: 4),
                //       // Second progress indicator
                //       _buildProgressIndicator(vm.controller2.text
                // .isNotEmpty),
                //       const SizedBox(width: 4),
                //       // Third progress indicator
                //       _buildProgressIndicator(vm.controller3.text
                // .isNotEmpty),
                //       const SizedBox(width: 4),
                //       // Fourth progress indicator
                //       _buildProgressIndicator(vm.controller4.text
                // .isNotEmpty),
                //       const SizedBox(width: 4),
                //       // Fifth progress indicator
                //       _buildProgressIndicator(vm.controller5.text
                // .isNotEmpty),
                //     ],
                //   ),
                // ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  'Personality Questionnaire',
                  style: size14W700(
                    textColor: Colors.white,
                    lineHeight: 1.29,
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Text(
                  'Please respond to the questions below.',
                  style: size14W400(
                    textColor: Colors.white,
                    lineHeight: 1.29,
                    letterSpacing: 0.28,
                  ),
                ),
                const SizedBox(
                  height: 15,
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
                        'Personal Information',
                        style: size18W700(
                          textColor: Colors.white,
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Text(
                        'Do you have a favorite animal? Why do you like it?',
                        style: size14W400(
                          textColor: Colors.white,
                          lineHeight: 1.29,
                          letterSpacing: 0.28,
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      GradientBorderTextField(
                        textInputAction: TextInputAction.next,
                        hintText: 'Response',
                        controller: vm.controller1,
                        focusNode: vm.focusNode1,
                        onChanged: (text) {
                          // Force UI rebuild when text changes
                          setState(() {});
                        },
                        inputFormatters: [
                          // limit to 50000 characters
                          LengthLimitingTextInputFormatter(50000),
                        ],
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Text(
                        'What kind of outdoor activities do you enjoy?',
                        style: size14W400(
                          textColor: Colors.white,
                          lineHeight: 1.29,
                          letterSpacing: 0.28,
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      GradientBorderTextField(
                        textInputAction: TextInputAction.next,
                        hintText: 'Response',
                        controller: vm.controller2,
                        focusNode: vm.focusNode2,
                        onChanged: (text) => setState(() {}),
                        inputFormatters: [
                          // limit to 50000 characters
                          LengthLimitingTextInputFormatter(50000),
                        ],
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Text(
                        "What's your favorite way to relax and unwind?",
                        style: size14W400(
                          textColor: Colors.white,
                          lineHeight: 1.29,
                          letterSpacing: 0.28,
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      GradientBorderTextField(
                        textInputAction: TextInputAction.next,
                        hintText: 'Response',
                        controller: vm.controller3,
                        focusNode: vm.focusNode3,
                        onChanged: (text) => setState(() {}),
                        inputFormatters: [
                          // limit to 50000 characters
                          LengthLimitingTextInputFormatter(50000),
                        ],
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Text(
                        '''
Do you have any pet peeves? Could you give me at least one example?''',
                        style: size14W400(
                          textColor: Colors.white,
                          lineHeight: 1.29,
                          letterSpacing: 0.28,
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      GradientBorderTextField(
                        textInputAction: TextInputAction.next,
                        hintText: 'Response',
                        controller: vm.controller4,
                        focusNode: vm.focusNode4,
                        onChanged: (text) => setState(() {}),
                        inputFormatters: [
                          // limit to 50000 characters
                          LengthLimitingTextInputFormatter(50000),
                        ],
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Text(
                        'Who is your celebrity crush and why?',
                        style: size14W400(
                          textColor: Colors.white,
                          lineHeight: 1.29,
                          letterSpacing: 0.28,
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      GradientBorderTextField(
                        textInputAction: TextInputAction.done,
                        hintText: 'Response',
                        controller: vm.controller5,
                        focusNode: vm.focusNode5,
                        onChanged: (text) => setState(() {}),
                        inputFormatters: [
                          // limit to 50000 characters
                          LengthLimitingTextInputFormatter(50000),
                        ],
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: () {
                          vm
                            ..resetStepThree()
                            ..goToMainStep(0);
                        },
                        child: Container(
                          width: double.infinity,
                          height: 50,
                          decoration: BoxDecoration(
                            color: ColorConst.btnBgColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              'Cancel',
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
                      GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: _allQuestionsAnswered
                            ? () async {
                                // Mark step 3 as completed
                                // vm
                                //   ..markStepAsCompleted(3)
                                //   ..goToMainStep(0)
                                //   ..previousSubStep(0);

                                try {
                                  await vm
                                      .submitPersonalityQuestionnaireStep3();
                                  // if (!context.mounted) return;
                                  // ScaffoldMessenger.of(context).showSnackBar(
                                  //   SnackBar(
                                  //     behavior: SnackBarBehavior.floating,
                                  //     content: Text(
                                  //       res!.stepThreeUploadPersonalityQuestionnaire
                                  //           .message,
                                  //     ),
                                  //   ),
                                  // );
                                } catch (e) {
                                  if (!context.mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      behavior: SnackBarBehavior.floating,
                                      content: Text('$e'),
                                    ),
                                  );
                                }
                                vm
                                  ..markStepAsCompleted(3)
                                  // ..goToMainStep(0)
                                  ..previousSubStep(0);
                              }
                            : null,
                        child: AbsorbPointer(
                          absorbing: state.isLoading,
                          child: Container(
                            width: double.infinity,
                            height: 50,
                            decoration: BoxDecoration(
                              color: _allQuestionsAnswered
                                  ? null
                                  : ColorConst.btnBgColor.withValues(
                                      alpha: 0.35,
                                    ),
                              borderRadius: BorderRadius.circular(8),
                              gradient: _allQuestionsAnswered
                                  ? const LinearGradient(
                                      colors: [
                                        ColorConst.gradientColor1,
                                        ColorConst.gradientColor2,
                                      ],
                                    )
                                  : null,
                            ),
                            child: Center(
                              child: Text(
                                'Save & Continue',
                                style: size18W700(
                                  textColor: Colors.white,
                                ),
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
        if (state.isLoading)
          Positioned.fill(
            child: AbsorbPointer(
              child: Container(
                color: Colors.black45,
                alignment: Alignment.center,
                child: const CircularProgressIndicator(),
              ),
            ),
          ),
      ],
    );
  }

  bool get _allQuestionsAnswered {
    final vm = ref.read(creatorsOnboardingViewmodelProvider.notifier);
    return vm.controller1.text.isNotEmpty &&
        vm.controller2.text.isNotEmpty &&
        vm.controller3.text.isNotEmpty &&
        vm.controller4.text.isNotEmpty &&
        vm.controller5.text.isNotEmpty;
  }
}
