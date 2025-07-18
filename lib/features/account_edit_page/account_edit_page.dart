import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/setttings_page/settings_page_widget/account_edit_avatar_border_widget.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class AccountEditPage extends ConsumerWidget {
  const AccountEditPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: ColorConst.appBgColor,
      appBar: AppBar(
        backgroundColor: ColorConst.appBgColor,
        leading: IconButton(
          tooltip: LocalizationService.translate('back_arrow'),
          onPressed: () {
            context.pop();
          },
          icon: SvgPicture.asset(
            ImageConst.arrowBack,
            semanticsLabel: LocalizationService.translate('back_arrow'),
            height: 22,
            width: 22,
          ),
        ),
        centerTitle: true,
        title: Text(
          semanticsLabel: LocalizationService.translate(
            'account_info',
          ),
          LocalizationService.translate(
            'account_info',
          ),
          style: size18W700(
            textColor: Colors.white,
            letterSpacing: 0.2,
          ),
        ),
        // title: SvgPicture.asset(
        //   ImageConst.appBarLogo,
        // ),
        // actions: [
        // Padding(
        //   padding: const EdgeInsets.all(8),
        //   child: Text(
        //     'Done',
        //     style: size14W700(
        //       textColor: ColorConst.lineBgColor,
        //       letterSpacing: 0.2,
        //     ),
        //   ),
        // ),
        // ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 20,
          horizontal: 16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SvgPicture.asset(ImageConst.accountIcon),
            const SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  children: [
                    const AccountEditAvatarBorder(
                      height: 80,
                      width: 80,
                    ),
                    Positioned(
                      top: 24,
                      bottom: 24,
                      left: 24,
                      right: 24,
                      child: SvgPicture.asset(
                        semanticsLabel: LocalizationService.translate(
                          'add_photo_icon',
                        ),
                        ImageConst.addAPhotoIcon,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            Text(
              semanticsLabel: LocalizationService.translate(
                'Username',
              ),
              LocalizationService.translate(
                'Username',
              ),
              style: size14W700(
                textColor: Colors.white,
                lineHeight: 1.29,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            TextField(
              readOnly: true,
              controller: TextEditingController(
                text: '@DaveyJ',
              ),
              style: size14W400(
                textColor: ColorConst.labelColor,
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
                    color: ColorConst.gradientColor1,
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
              height: 3,
            ),
            Text(
              semanticsLabel: LocalizationService.translate(
                'username_cannot_change',
              ),
              LocalizationService.translate(
                'username_cannot_change',
              ),
              style: size14W400(
                textColor: Colors.white.withValues(
                  alpha: 0.5,
                ),
                lineHeight: 1.29,
                letterSpacing: 0.2,
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Text(
              semanticsLabel: LocalizationService.translate(
                'display_name',
              ),
              LocalizationService.translate(
                'display_name',
              ),
              style: size14W700(
                textColor: Colors.white,
                lineHeight: 1.29,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            TextField(
              controller: TextEditingController(
                text: 'Dave Jones',
              ),
              style: size14W400(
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
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Text(
              semanticsLabel: LocalizationService.translate(
                'email',
              ),
              LocalizationService.translate(
                'email',
              ),
              style: size14W700(
                textColor: Colors.white,
                lineHeight: 1.29,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            TextField(
              controller: TextEditingController(
                text: 'david@email.com',
              ),
              style: size14W400(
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
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Text(
              semanticsLabel: LocalizationService.translate(
                'phone_number',
              ),
              LocalizationService.translate(
                'phone_number',
              ),
              style: size14W700(
                textColor: Colors.white,
                lineHeight: 1.29,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            TextField(
              controller: TextEditingController(
                text: '(123)-555-6789',
              ),
              style: size14W400(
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
              ),
            ),
            const Spacer(),
            Container(
              height: 50,
              width: double.infinity,
              decoration: BoxDecoration(
                color: ColorConst.btnBgColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                   semanticsLabel: LocalizationService.translate(
                'confirm',
              ),
              LocalizationService.translate(
                'confirm',
              ),
                  style: size18W700(
                    textColor: Colors.white.withValues(
                      alpha: 0.30,
                    ),
                  ),
                ),
              ),
            ),
            // Row(
            //   children: [
            //     const Icon(
            //       Icons.logout_outlined,
            //       color: ColorConst.logoutIconTextColor,
            //     ),
            //     const SizedBox(
            //       width: 10,
            //     ),
            //     Text(
            //       'Log Out',
            //       style: size14W700(
            //         textColor: ColorConst.logoutIconTextColor,
            //         lineHeight: 1.29,
            //       ),
            //     ),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }
}
