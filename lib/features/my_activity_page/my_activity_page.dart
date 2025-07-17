import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/setttings_page/settings_page_widget/settings_options_card_widget.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class MyActivityPage extends ConsumerWidget {
  const MyActivityPage({super.key});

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
            semanticsLabel: LocalizationService.translate('back_arrow'),
            ImageConst.arrowBack,
            height: 22,
            width: 22,
          ),
        ),
        title: Text(
          LocalizationService.translate('my_activity'),
          style: size18W700(
            textColor: Colors.white,
            letterSpacing: 0.2,
          ),
        ),
        centerTitle: true,
        // title: SvgPicture.asset(
        //   ImageConst.appBarLogo,
        // ),
        // actions: [
        //   Padding(
        //     padding: const EdgeInsets.all(8),
        //     child: Text(
        //       'Done',
        //       style: size14W700(
        //         textColor: ColorConst.lineBgColor,
        //         letterSpacing: 0.2,
        //       ),
        //     ),
        //   ),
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
            // const SizedBox(
            //   height: 10,
            // ),
            // SvgPicture.asset(ImageConst.myActivityIcon),
            const SizedBox(
              height: 10,
            ),
            Text(
              LocalizationService.translate('chat'),
              style: size14W700(
                textColor: ColorConst.gradientColor1,
                lineHeight: 1.29,
                letterSpacing: 0.2,
              ),
            ),
            SettinsOptionCard(
              icon: ImageConst.deletIcon,
              title: LocalizationService.translate('deleted_chats'),
              subTitle: LocalizationService.translate(
                'view_delete_chat_history',
              ),
              onTap: () => context.push(
                RoutePath.deletedChatsPage,
              ),
            ),
            SettinsOptionCard(
              icon: ImageConst.errorIcon,
              title: LocalizationService.translate('reported_chats'),
              subTitle: LocalizationService.translate(
                'view_reported_chat_history',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
