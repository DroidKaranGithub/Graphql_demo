import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';

class NetworkErrorDialog extends StatelessWidget {
  const NetworkErrorDialog({
    required this.onRetry,
    required this.onDismiss,
    super.key,
  });

  final VoidCallback onRetry;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    return AlertDialog.adaptive(
      backgroundColor: ColorConst.appBarBgColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      title: Row(
        children: [
          const Icon(
            Icons.wifi_off_rounded,
            color: Colors.red,
            size: 28,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              LocalizationService.translate('no_internet_connection'),
              style: size20W700(
                textColor: Colors.black,
                lineHeight: 1.28,
                letterSpacing: 0.27,
              ),
            ),
          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            LocalizationService.translate(
              'check_internet_connection_try_again',
            ),
            style: size16W400(
              textColor: Colors.black87,
              lineHeight: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          const Icon(
            Icons.signal_wifi_connected_no_internet_4_rounded,
            size: 64,
            color: Colors.red,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: onDismiss,
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          ),
          child: Text(
            LocalizationService.translate('dismiss'),
            style: size16W400(
              textColor: Colors.grey[600],
            ),
          ),
        ),
        ElevatedButton(
          onPressed: onRetry,
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorConst.fontAppColor,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            LocalizationService.translate('retry'),
            style: size16W600(
              textColor: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
