import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/influencer_onboarding_viewmodel.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/welcome_dashboard_widgets/getting_start_card_widget.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class WelcomeWidget extends ConsumerStatefulWidget {
  const WelcomeWidget({super.key});
  @override
  ConsumerState<WelcomeWidget> createState() => _WelcomeWidgetState();
}

class _WelcomeWidgetState extends ConsumerState<WelcomeWidget> {
  @override
  void initState() {
    super.initState();
    // WidgetsBinding.instance.addPostFrameCallback((_) async {
    //   final vm = ref.read(creatorsOnboardingViewmodelProvider.notifier);
    //   try {
    //     await vm.fetchOnboardingProgress(
    //       userId: 'e712b0c3-b6a0-4ade-be56-f916ddc15a9e',
    //     );
    //   } catch (e) {
    //     if (mounted) {
    //       ScaffoldMessenger.of(context).showSnackBar(
    //         SnackBar(content: Text(e.toString())),
    //       );
    //     }
    //   }
    // });
  }

  @override
  Widget build(BuildContext context) {
    final vm = ref.watch(creatorsOnboardingViewmodelProvider.notifier);
    final state = ref.watch(creatorsOnboardingViewmodelProvider);
    final secureTokenStorageViewModel =
        ref.read(secureTokenStorageServiceProvider);
        debugPrint('COMPLETED STEP -> ${state.completedSteps}');
    return Stack(
      children: [
        Column(
          children: [
            const SizedBox(
              height: 20,
            ),
            Text(
              'Welcome back, ${state.loginUserData?.firstName}!',
              style: size32W500(
                textColor: Colors.white,
                lineHeight: 1.75,
                letterSpacing: 0.64,
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(
                horizontal: 8,
              ),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF9557F1),
                    Color(0xFF792CEC),
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Getting Started',
                    style: size14W700(
                      textColor: Colors.white,
                      lineHeight: 1.29,
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    '''
    There are a just a few more additional steps to create your first avatar. ''',
                    style: size14W400(
                      textColor: Colors.white,
                      lineHeight: 1.29,
                      letterSpacing: 0.2,
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  GettingStartCardWidget(
                    title: state.completedSteps.contains(1)
                        ? 'COMPLETE'
                        : 'STEP 1',
                    subtitle: 'Verify your Identity',
                    time: '1-2 Minutes',
                    isCompleted: state.completedSteps.contains(1),
                    stepIndex: 1,
                    onTap: () {
                      vm
                        ..goToMainStep(1)
                        ..nextSubStep(1);
                    },
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  GettingStartCardWidget(
                    title: state.completedSteps.contains(2)
                        ? 'COMPLETE'
                        : 'STEP 2',
                    subtitle: '''Upload a short video of yourself speaking''',
                    time: '1-2 Minutes',
                    isCompleted: state.completedSteps.contains(2),
                    stepIndex: 2,
                    onTap: () {
                      vm
                        ..goToMainStep(2)
                        ..nextSubStep(1);
                    },
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  GettingStartCardWidget(
                    title: state.completedSteps.contains(3)
                        ? 'COMPLETE'
                        : 'STEP 3',
                    subtitle: '''Answer a few questions about yourself''',
                    time: '5-10 Minutes',
                    isCompleted: state.completedSteps.contains(3),
                    stepIndex: 3,
                    onTap: () {
                      vm
                        ..goToMainStep(3)
                        ..nextSubStep(1);
                    },
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  GettingStartCardWidget(
                    title: state.completedSteps.contains(4)
                        ? 'COMPLETE'
                        : 'STEP 4',
                    subtitle: '''Complete an introductory interview''',
                    time: '8-10 Minutes',
                    isCompleted: state.completedSteps.contains(4),
                    stepIndex: 4,
                    onTap: () {
                      vm
                        ..goToMainStep(4)
                        ..nextSubStep(1);
                    },
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () async {
                      final userdata =
                          await secureTokenStorageViewModel.getUserData();
                      debugPrint(
                        'UserData--->${userdata?.ciamUserId}',
                      );
                      if (context.mounted) {
                        final steps = await ref
                            .read(
                              creatorsOnboardingViewmodelProvider.notifier,
                            )
                            .fetchOnboardingProgress(
                              userId: userdata!.ciamUserId.toString(),
                              context,
                            );

                        final allDone = const {1, 2, 3, 4}
                            .difference(steps.toSet())
                            .isEmpty;

                        if (!context.mounted) return;
                        if (allDone) {
                          context.go(RoutePath.creatorsOnDashboardPage);
                        } else {
                          errorDialog(context);
                        }
                      }
                    },
                    child: Container(
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(
                          alpha: 0.5,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          'Create My Avatar',
                          style: size18W700(
                            textColor: ColorConst.labelColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        // if (state.isLoading)
        //   Container(
        //     color: Colors.transparent,
        //     height: double.infinity,
        //     width: double.infinity,
        //     child: const Center(
        //       child: CircularProgressIndicator(
        //         color: ColorConst.gradientColor1,
        //       ),
        //     ),
        //   ),
      ],
    );
  }

  void errorDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog.adaptive(
        backgroundColor: ColorConst.appBarBgColor,
        title: Text(
          'iVatar',
          style: size20W700(
            textColor: Colors.black,
            lineHeight: 1.28,
            letterSpacing: 0.27,
          ),
        ),
        content: Text(
          'Please complete remaining steps',
          style: size18W700(
            textColor: Colors.black,
            lineHeight: 1.28,
            letterSpacing: 0.27,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              context.pop();
            },
            child: Text(
              LocalizationService.translate('ok'),
              style: size18W700(
                textColor: Colors.black,
                lineHeight: 1.28,
                letterSpacing: 0.27,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
