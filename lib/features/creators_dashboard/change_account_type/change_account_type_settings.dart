import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/account_role_page/select_account_role_viewmodel.dart';
import 'package:flutter_avatar_connex/features/account_role_page/widget/select_account_role_card_widget.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/common_widget/creators_dashboard_custom_app_bar.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class ChangeAccountTypeSettings extends ConsumerWidget {
  const ChangeAccountTypeSettings({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(selectAccountTypeViewModelProvider);
    final viewmodel = ref.watch(secureTokenStorageServiceProvider);
    return Stack(
      children: [
        Scaffold(
          backgroundColor: ColorConst.appBgColor,
          body: SafeArea(
            child: Column(
              children: [
                const CreatorsDashboardCutsomAppBarWidget(),
                const SizedBox(
                  height: 10,
                ),
                const Divider(
                  color: ColorConst.lineBgColor,
                  height: 2,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 10,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SvgPicture.asset(
                        semanticsLabel: 'Account type logo',
                        ImageConst.accountTypeTextLogo,
                      ),
                      GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: () {
                          context.pop();
                        },
                        child: const Icon(
                          Icons.keyboard_arrow_down,
                          color: ColorConst.lineBgColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(
                  color: ColorConst.lineBgColor,
                  height: 2,
                ),
                const SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                ),
                const Spacer(),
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
                        if (vm.title!.toUpperCase() == 'INFLUENCER') {}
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
        if (vm.isLoading)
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
