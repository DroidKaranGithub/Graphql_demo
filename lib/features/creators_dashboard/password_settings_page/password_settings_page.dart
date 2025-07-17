import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/common_widget/bottom_part_widget.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class PasswordSettingsPage extends ConsumerWidget {
  const PasswordSettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: ColorConst.appBgColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SvgPicture.asset(
                     semanticsLabel: LocalizationService.translate(
                          'avatar_connex_logo',
                        ),
                    ImageConst.avatarConnexLogo,
                  ),
                  Row(
                    children: [
                      SvgPicture.asset(
                         semanticsLabel: LocalizationService.translate(
                          'notification_icon',
                        ),
                        ImageConst.notificationsReadIcon,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      const GradientBorderAvatar(
                        height: 30,
                        width: 30,
                      ),
                    ],
                  ),
                ],
              ),
            ),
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
                      semanticsLabel: LocalizationService.translate(
                          'password_text_logo',
                        ),
                    ImageConst.passwordLogo,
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
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(
                      height: 5,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Update Password',
                            style: size32W600(
                              textColor: Colors.white,
                              lineHeight: 1.5,
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Text(
                            'Current Password',
                            style: size14W700(
                              textColor: Colors.white,
                              lineHeight: 1.29,
                            ),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          TextField(
                            obscureText: true,
                            obscuringCharacter: '●',
                            controller: TextEditingController(
                              text: '123456789',
                            ),
                            style: size20W500(
                              textColor: Colors.white,
                              lineHeight: 1.28,
                              letterSpacing: 0.2,
                            ),
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(
                                vertical: 16,
                                horizontal: 12,
                              ),
                              filled: true,
                              fillColor: Colors.transparent,
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: ColorConst.lineBgColor,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: ColorConst.gradientColor1,
                                ),
                              ),
                              suffixIcon: const Icon(
                                Icons.check_circle_outline,
                                color: ColorConst.gradientColor1,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Text(
                            'New Password',
                            style: size14W700(
                              textColor: Colors.white,
                              lineHeight: 1.29,
                            ),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          TextField(
                            obscureText: true,
                            obscuringCharacter: '●',
                            controller: TextEditingController(
                              text: '123456789',
                            ),
                            style: size20W500(
                              textColor: Colors.white,
                              lineHeight: 1.28,
                              letterSpacing: 0.2,
                            ),
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(
                                vertical: 16,
                                horizontal: 12,
                              ),
                              filled: true,
                              fillColor: Colors.transparent,
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: ColorConst.lineBgColor,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: ColorConst.gradientColor1,
                                ),
                              ),
                              suffixIcon: const Icon(
                                Icons.check_circle_outline,
                                color: ColorConst.gradientColor1,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Text(
                            'Confirm Password',
                            style: size14W700(
                              textColor: Colors.white,
                              lineHeight: 1.29,
                            ),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          TextField(
                            obscureText: true,
                            obscuringCharacter: '●',
                            controller: TextEditingController(
                              text: '123456789',
                            ),
                            style: size20W500(
                              textColor: Colors.white,
                              lineHeight: 1.28,
                              letterSpacing: 0.2,
                            ),
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(
                                vertical: 16,
                                horizontal: 12,
                              ),
                              filled: true,
                              fillColor: Colors.transparent,
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: ColorConst.lineBgColor,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: ColorConst.gradientColor1,
                                ),
                              ),
                              suffixIcon: const Icon(
                                Icons.check_circle_outline,
                                color: ColorConst.gradientColor1,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 50,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  behavior: HitTestBehavior.translucent,
                                  onTap: () {
                                    context.pop();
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
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Expanded(
                                child: GestureDetector(
                                  behavior: HitTestBehavior.translucent,
                                  onTap: () {},
                                  child: Container(
                                    width: double.infinity,
                                    height: 50,
                                    decoration: BoxDecoration(
                                      color: ColorConst.btnBgColor,
                                      borderRadius: BorderRadius.circular(8),
                                      gradient: const LinearGradient(
                                        colors: [
                                          ColorConst.gradientColor1,
                                          ColorConst.gradientColor2,
                                        ],
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        'Update',
                                        style: size18W700(
                                          textColor: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const BottomPartWidget(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
