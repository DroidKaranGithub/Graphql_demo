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

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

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
        centerTitle: true,
        title: SvgPicture.asset(
          semanticsLabel: LocalizationService.translate('new_app_bar_icon'),
          ImageConst.appBarLogo,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 10,
            horizontal: 16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 10,
              ),
              SvgPicture.asset(
                semanticsLabel: LocalizationService.translate('settings_icon'),
                ImageConst.settingsLogo,
              ),
              const SizedBox(
                height: 30,
              ),
              Text(
                LocalizationService.translate('your_account'),
                style: size14W700(
                  lineHeight: 1.29,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              SettinsOptionCard(
                icon: ImageConst.accountCircleIcon,
                title: LocalizationService.translate('account_info'),
                subTitle: LocalizationService.translate(
                  'manage_information_account',
                ),
                onTap: () => context.push(RoutePath.accountEditPage),
              ),
              SettinsOptionCard(
                icon: ImageConst.lockIcon,
                title: LocalizationService.translate('change_password'),
                subTitle: LocalizationService.translate(
                  'change_your_password_anytime',
                ),
                onTap: () => context.push(RoutePath.passwordUpdatePage),
              ),
              SettinsOptionCard(
                icon: ImageConst.timelineIcon,
                title: LocalizationService.translate('my_activity'),
                subTitle: LocalizationService.translate(
                  'change_your_password_anytime',
                ),
                onTap: () => context.push(RoutePath.myActivityPage),
              ),
              const SizedBox(
                height: 30,
              ),
              Text(
                LocalizationService.translate('billing_info'),
                style: size14W700(
                  lineHeight: 1.29,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              SettinsOptionCard(
                icon: ImageConst.creditCardIcon,
                title: LocalizationService.translate('payment_info'),
                subTitle: LocalizationService.translate('update_your_credits'),
                onTap: () => context.push(RoutePath.paymentInfoPage),
              ),
              SettinsOptionCard(
                icon: ImageConst.currencyExchangeIcon,
                title: LocalizationService.translate('manage_subscription'),
                subTitle: LocalizationService.translate('view_and_manage'),
                onTap: () => context.push(RoutePath.subscriptionPage),
              ),
              const SizedBox(
                height: 30,
              ),
              Text(
                LocalizationService.translate('preferences'),
                style: size14W700(
                  lineHeight: 1.29,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              SettinsOptionCard(
                icon: ImageConst.contactsIcon,
                title: LocalizationService.translate('chat_experience'),
                subTitle: LocalizationService.translate('choose_message'),
                onTap: () => context.push(RoutePath.chatExperiencePage),
              ),
              SettinsOptionCard(
                icon: ImageConst.favoriteWhiteIcon,
                title: LocalizationService.translate('favorites'),
                subTitle: LocalizationService.translate('favorites_subtitle'),
                onTap: () => context.push(RoutePath.favoritesPage),
              ),
              SettinsOptionCard(
                icon: ImageConst.sellIcon,
                title: LocalizationService.translate('topics'),
                subTitle: LocalizationService.translate('topics_subtitle'),
                onTap: () => context.push(RoutePath.topicsPage),
              ),
              const SizedBox(
                height: 30,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
