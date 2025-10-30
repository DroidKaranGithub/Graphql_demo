import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/after_login_page/after_login_page_state.dart';
import 'package:flutter_avatar_connex/features/after_login_page/after_login_page_viewmodel.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class AfterLoginPage extends ConsumerWidget {
  const AfterLoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(afterLoginPageViewModelProvider.notifier);
    ref.listen<AfterLoginPageState>(
      afterLoginPageViewModelProvider,
      (previous, next) {
        final loginData = next.newLoginUserData;
        if (previous?.newLoginUserData == null &&
            loginData != null &&
            context.mounted) {
          if (loginData.userType == 'INFLUENCER') {
            vm.fetchOnboardingProgress(
              context,
              userId: loginData.ciamUserId ?? '',
            );
          } else {
            context.go(RoutePath.dashBoard);
          }
        }
      },
    );
    return Scaffold(
      backgroundColor: ColorConst.appBarBgColor,
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.white12,
          ),
          height: 100,
          width: 250,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Initializing profile....',
                style: size18W400(
                  textColor: ColorConst.gradientColor1,
                ),
              ),
              const SizedBox(height: 20),
              const Center(
                child: CircularProgressIndicator(
                  color: ColorConst.gradientColor1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
