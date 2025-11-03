import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/dashboard/dashboard_widget/avatar_border_widget.dart';
import 'package:flutter_avatar_connex/features/provider/user_provider.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/services/descope_service.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class CreatorsDashboardCutsomAppBarWidget extends ConsumerWidget {
  const CreatorsDashboardCutsomAppBarWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userViewModel = ref.watch(userProvider);
    return Padding(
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
            ImageConst.newIvatarIcons,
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
              GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () {
                  // ref.read(descopeServiceProvider).logout(context);
                },
                child: GradientBorderAvatar(
                  height: 30,
                  width: 30,
                  imageUrl: userViewModel?.profileImagePath,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
