import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CommonAppBar({
    super.key,
    this.onBackPressed,
    this.showBackButton = true,
    this.actions,
    this.backgroundColor = Colors.transparent,
    this.elevation = 0,
  });
  final VoidCallback? onBackPressed;
  final bool showBackButton;
  final List<Widget>? actions;
  final Color backgroundColor;
  final double elevation;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      elevation: elevation,
      leading: showBackButton
          ? IconButton(
              tooltip: LocalizationService.translate('back_arrow'),
              key: const Key('back_button'),
              icon: SvgPicture.asset(
                semanticsLabel: LocalizationService.translate('back_arrow'),
                'assets/images/icons/arrow_back.svg',
                height: 24,
                colorFilter:
                    const ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
              onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
            )
          : null,
      title: Center(
        child: SvgPicture.asset(
          semanticsLabel: LocalizationService.translate('new_app_bar_icon'),
          'assets/images/Logo.svg',
          key: const Key('app_logo'),
          height: 24,
          colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
        ),
      ),
      actions: actions ??
          [
            IconButton(
              tooltip: LocalizationService.translate('more_option_icon'),
              icon: const Icon(Icons.more_vert, color: Colors.transparent),
              onPressed: () {},
            ),
          ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
