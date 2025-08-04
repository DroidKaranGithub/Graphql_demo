import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ErrorAlertDialog extends ConsumerWidget {
  const ErrorAlertDialog({
    required this.title,
    required this.message,
    super.key,
  });
  final String title;
  final String message;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AlertDialog.adaptive(
      title: Text(
        title,
        style: size20W700(
          textColor: Colors.black,
          lineHeight: 1.28,
          letterSpacing: 0.27,
        ),
      ),
      content: Text(
        message,
        style: size18W700(
          textColor: Colors.black,
          lineHeight: 1.28,
          letterSpacing: 0.27,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text(
            LocalizationService.translate('ok'),
            style: size18W700(
              textColor: Colors.black,
              lineHeight: 1.28,
              letterSpacing: 0.27,
            ),
          ),
        ),
      ],
    );
  }
}
