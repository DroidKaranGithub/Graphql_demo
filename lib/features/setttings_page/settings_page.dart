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
              SvgPicture.asset(ImageConst.settingsLogo),
              const SizedBox(
                height: 30,
              ),
              Text(
                'Your Account',
                style: size14W700(
                  lineHeight: 1.29,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              SettinsOptionCard(
                icon: ImageConst.accountCircleIcon,
                title: 'Account Info',
                subTitle: 'Manage information about your profile and account.',
                onTap: () => context.push(RoutePath.accountEditPage),
              ),
              SettinsOptionCard(
                icon: ImageConst.lockIcon,
                title: 'Change Password',
                subTitle: 'Change your password at any time.',
                onTap: () => context.push(RoutePath.passwordUpdatePage),
              ),
              SettinsOptionCard(
                icon: ImageConst.timelineIcon,
                title: 'My Activity',
                subTitle: 'Change your password at any time.',
                onTap: () => context.push(RoutePath.myActivityPage),
              ),
              const SizedBox(
                height: 30,
              ),
              Text(
                'Billing Info',
                style: size14W700(
                  lineHeight: 1.29,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              SettinsOptionCard(
                icon: ImageConst.creditCardIcon,
                title: 'Payment Info',
                subTitle:
                    'Update your preferred way to pay for in-app credits.',
                onTap: () => context.push(RoutePath.paymentInfoPage),
              ),
              SettinsOptionCard(
                icon: ImageConst.currencyExchangeIcon,
                title: 'Manage Subscriptions',
                subTitle: 'View and manage which creators you pay to follow.',
                onTap: () => context.push(RoutePath.subscriptionPage),
              ),
              const SizedBox(
                height: 30,
              ),
              Text(
                'Preferences',
                style: size14W700(
                  lineHeight: 1.29,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              SettinsOptionCard(
                icon: ImageConst.contactsIcon,
                title: 'Chat Experience',
                subTitle:
                    'Choose how you’d like to receive messages from creators.',
                onTap: () => context.push(RoutePath.chatExperiencePage),
              ),
              SettinsOptionCard(
                icon: ImageConst.favoriteWhiteIcon,
                title: 'Favorites',
                subTitle: '''
See AvatarConnex creators that you’ve saved as your favorites.''',
                onTap: () => context.push(RoutePath.favoritesPage),
              ),
              SettinsOptionCard(
                icon: ImageConst.sellIcon,
                title: 'Topics',
                subTitle:
                    'Pick which creator categories to see featured in the app.',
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
