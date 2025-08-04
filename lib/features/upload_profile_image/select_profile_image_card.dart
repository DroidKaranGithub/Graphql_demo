import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SelectProfileImageCard extends StatelessWidget {
  const SelectProfileImageCard({
    required this.onSelectFilePressed,
    super.key,
  });

  final Future<void> Function() onSelectFilePressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          semanticsLabel: LocalizationService.translate('profile_image'),
          LocalizationService.translate('profile_image'),
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 320,
          margin: const EdgeInsets.only(bottom: 40),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: const Color(0x4DFFFFFF),
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  semanticsLabel: LocalizationService.translate(
                    'union_18_plus_icon',
                  ),
                  'assets/images/icons/account_box.svg',
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: 150,
                  height: 44,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0x40FFFFFF)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: onSelectFilePressed,
                    child: Text(
                      semanticsLabel: LocalizationService.translate(
                        'select_file',
                      ),
                      LocalizationService.translate('select_file'),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
