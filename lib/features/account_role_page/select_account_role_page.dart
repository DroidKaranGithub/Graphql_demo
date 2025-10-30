import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/account_role_page/select_account_role_viewmodel.dart';
import 'package:flutter_avatar_connex/features/account_role_page/widget/select_account_role_card_widget.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/influencer_onboarding_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class SelectAccountRolePage extends ConsumerWidget {
  const SelectAccountRolePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(selectAccountTypeViewModelProvider);
    final creatorsVm = ref.watch(creatorsOnboardingViewmodelProvider);
    final viewmodel = ref.watch(secureTokenStorageServiceProvider);

    return Stack(
      children: [
        Scaffold(
          backgroundColor: ColorConst.appBgColor,
          appBar: AppBar(
            backgroundColor: ColorConst.appBgColor,
            automaticallyImplyLeading: false,
            titleSpacing: 0,
            leading: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                context.pop();
              },
              child: Icon(
                semanticLabel: LocalizationService.translate(
                  'back_arrow',
                ),
                Icons.arrow_back,
                color: Colors.white,
              ),
            ),
            title: SvgPicture.asset(
              ImageConst.newAppBarIconLogo,
              semanticsLabel: LocalizationService.translate(
                'new_app_bar_icon',
              ),
              height: 30,
              width: 30,
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn,
              ),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 10,
              horizontal: 20,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 10,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    SvgPicture.asset(
                      semanticsLabel:
                          LocalizationService.translate('account_text_icon'),
                      ImageConst.accountTextIcon,
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () {
                        ref
                            .read(selectAccountTypeViewModelProvider.notifier)
                            .setTitle('Fan');
                      },
                      child: AccountTypeCardWidget(
                        icon: ImageConst.fanAccountIcon,
                        title: 'Fan',
                        subtitle: '''
You are a fan of influencers, artists, and talents.''',
                        label: 'Fan select account icon',
                        isCardSlected: vm.title == 'Fan',
                      ),
                    ),
                    GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () {
                        ref
                            .read(selectAccountTypeViewModelProvider.notifier)
                            .setTitle('Influencer');
                      },
                      child: AccountTypeCardWidget(
                        icon: ImageConst.creatorAccountIcon,
                        title: 'Creator',
                        subtitle:
                            '''You are an influencer, artist, or talent who wants to manage your own account.''',
                        label: 'Creator select account icon',
                        isCardSlected: vm.title == 'Influencer',
                      ),
                    ),
                    GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () {
                        ref
                            .read(selectAccountTypeViewModelProvider.notifier)
                            .setTitle('Agency + Talent Manager');
                      },
                      child: AccountTypeCardWidget(
                        icon: ImageConst.agnecyTalentAccountIcon,
                        title: 'Agency + Talent Manager',
                        subtitle:
                            '''You manage multiple influencers and artists and will have additional users.''',
                        label: 'Agency + Talent Manager select account icon',
                        isCardSlected: vm.title == 'Agency + Talent Manager',
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () async {
                    final userdata = await viewmodel.getUserData();
                    debugPrint(
                      'UserData--->${userdata?.userType}',
                    );
                    debugPrint(
                      'UserData--->${vm.title}',
                    );
                    if (userdata?.userType != vm.title!.toUpperCase()) {
                      final response = await ref
                          .read(selectAccountTypeViewModelProvider.notifier)
                          .updateUserType(vm.title!.toUpperCase());
                      debugPrint('User type updated response--->$response');
                      if (response?.updateUserType?.success ?? false) {
                        await viewmodel.updateUserType(vm.title!.toUpperCase());
                        if (vm.title!.toUpperCase() == 'INFLUENCER') {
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
                              await context.push(
                                RoutePath.influencerOnBoardingWelcomePage,
                              );
                            }
                          }
                        }
                      }
                    }
                  },
                  child: Container(
                    height: 50,
                    margin: const EdgeInsets.only(bottom: 20),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: vm.title == null
                          ? ColorConst.btnBgColor.withValues(alpha: 0.6)
                          : ColorConst.btnBgColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child:
                          // vm.title == null
                          //     ? const CircularProgressIndicator(
                          //         color: Colors.white,
                          //         strokeWidth: 2,
                          //       )
                          //     :
                          Text(
                        'Change Account Type',
                        style: size18W700(
                          textColor: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (creatorsVm.isLoading || vm.isLoading)
          Container(
            color: Colors.transparent,
            height: double.infinity,
            width: double.infinity,
            child: const Center(
              child: CircularProgressIndicator(
                color: ColorConst.gradientColor1,
              ),
            ),
          ),
      ],
    );
  }
}
