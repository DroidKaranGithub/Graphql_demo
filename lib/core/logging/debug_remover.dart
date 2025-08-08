// ignore_for_file: avoid_print

import 'dart:io';

/// Utility to help remove debug prints from production code
/// This is a development tool and should not be included in production builds
void main() async {
  final files = [
    'lib/services/firebase_messaging_service.dart',
    'lib/localization_service.dart',
    'lib/features/chat_page/chat_page_viewmodel.dart',
    'lib/features/chat_page/chat_page.dart',
    'lib/repositories/user/user_repository_impl.dart',
    'lib/features/creators_onboarding/creators_onboarding_viewmodel.dart',
    'lib/features/add_credits/add_credits_widgets/payment_methods_list.dart',
    'lib/features/creators_dashboard/chat_logs/widgets/chat_list_widget.dart',
    'lib/features/creators_dashboard/chat_logs/widgets/flagged_dialogue.dart',
    'lib/features/creators_dashboard/chat_logs/chat_logs_chat_page.dart',
  ];

  for (final filePath in files) {
    await _processFile(filePath);
  }

  print('Debug print removal completed');
}

Future<void> _processFile(String filePath) async {
  final file = File(filePath);
  if (!file.existsSync()) {
    print('File not found: $filePath');
    return;
  }

  var content = await file.readAsString();

  // Add import if not present
  if (!content.contains(
    "import 'package:flutter_avatar_connex/core/logging/app_logger.dart'",
  )) {
    final importIndex = content.indexOf('import ');
    if (importIndex != -1) {
      final firstImportEnd = content.indexOf('\n', importIndex);
      content =
          "${content.substring(0, firstImportEnd + 1)}import 'package:flutter_avatar_connex/core/logging/app_logger.dart';\n${content.substring(firstImportEnd + 1)}";
    }
  }

  // Replace debug prints
  content = content.replaceAllMapped(
    RegExp(r'debugPrint\((.*?)\);', multiLine: true, dotAll: true),
    (match) {
      final message = match.group(1)?.trim() ?? '';
      if (message.contains('Token') ||
          message.contains('JWT') ||
          message.contains('session')) {
        return "AppLogger.sensitive('Sensitive data redacted');";
      } else if (message.contains('Error') ||
          message.contains('error') ||
          message.contains('failed')) {
        return "AppLogger.error('Debug message removed for production');";
      } else {
        return "AppLogger.debug('Debug message removed for production');";
      }
    },
  );

  // Replace print statements
  content = content.replaceAllMapped(
    RegExp(r'print\((.*?)\);', multiLine: true, dotAll: true),
    (match) {
      final message = match.group(1)?.trim() ?? '';
      if (message.contains('Token') ||
          message.contains('FCM') ||
          message.contains('session')) {
        return "AppLogger.sensitive('Sensitive data redacted');";
      } else if (message.contains('Error') ||
          message.contains('error') ||
          message.contains('failed')) {
        return "AppLogger.error('Debug message removed for production');";
      } else {
        return "AppLogger.debug('Debug message removed for production');";
      }
    },
  );

  await file.writeAsString(content);
  print('Processed: $filePath');
}
