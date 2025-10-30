import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/core/permissions/permission_manager.dart';
import 'package:permission_handler/permission_handler.dart';

/// Helper class for showing permission dialogs and handling user interactions
class PermissionDialogHelper {
  /// Show a dialog explaining why permission is needed
  static Future<bool> showPermissionRationale(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = 'Grant Permission',
    String cancelText = 'Cancel',
  }) async {
    if (!context.mounted) return false;

    AppLogger.debug('Showing permission rationale dialog');

    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(cancelText),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(confirmText),
            ),
          ],
        );
      },
    );

    return result ?? false;
  }

  /// Show dialog for permanently denied permissions
  static Future<bool> showPermanentlyDeniedDialog(
    BuildContext context, {
    required String title,
    required String message,
    String settingsText = 'Open Settings',
    String cancelText = 'Cancel',
  }) async {
    if (!context.mounted) return false;

    AppLogger.debug('Showing permanently denied permission dialog');

    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(message),
              const SizedBox(height: 16),
              const Text(
                'To enable this feature, please grant permission in Settings.',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(cancelText),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(settingsText),
            ),
          ],
        );
      },
    );

    return result ?? false;
  }

  /// Show generic error dialog
  static Future<void> showErrorDialog(
    BuildContext context, {
    required String title,
    required String message,
    String buttonText = 'OK',
  }) async {
    if (!context.mounted) return;

    AppLogger.debug('Showing permission error dialog');

    await showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(buttonText),
            ),
          ],
        );
      },
    );
  }

  /// Handle microphone permission request with user feedback
  static Future<bool> requestMicrophoneWithDialog(
    BuildContext context,
  ) async {
    // First, check if we should show rationale
    final shouldShowRationale = await _shouldShowRationale(
      Permission.microphone,
    );
    if (!context.mounted) return false;
    if (shouldShowRationale) {
      final userConsent = await showPermissionRationale(
        context,
        title: 'Microphone Permission Required',
        message: '''
This app needs microphone access to record voice messages and enable voice chat features.''',
      );

      if (!userConsent) {
        AppLogger.debug('User declined microphone permission rationale');
        return false;
      }
    }

    final result = await PermissionManager.requestMicrophonePermission();

    if (result.isGranted) {
      return true;
    } else if (result.isPermanentlyDenied) {
      if (!context.mounted) return false;
      final openSettings = await showPermanentlyDeniedDialog(
        context,
        title: 'Microphone Permission Denied',
        message: result.message ??
            'Microphone access is required for voice features.',
      );

      if (openSettings) {
        await PermissionManager.openAppSettings();
      }
      return false;
    } else if (result.isError) {
      if (!context.mounted) return false;
      await showErrorDialog(
        context,
        title: 'Permission Error',
        message: result.message ?? 'Failed to request microphone permission.',
      );
      return false;
    }

    return false;
  }

  /// Handle camera permission request with user feedback
  static Future<bool> requestCameraWithDialog(
    BuildContext context,
  ) async {
    final shouldShowRationale = await _shouldShowRationale(Permission.camera);

    if (shouldShowRationale) {
      if (!context.mounted) return false;
      final userConsent = await showPermissionRationale(
        context,
        title: 'Camera Permission Required',
        message: '''
This app needs camera access to record videos and capture photos for avatar creation.''',
      );

      if (!userConsent) return false;
    }

    final result = await PermissionManager.requestCameraPermission();

    if (result.isGranted) {
      return true;
    } else if (result.isPermanentlyDenied) {
      if (!context.mounted) return false;
      final openSettings = await showPermanentlyDeniedDialog(
        context,
        title: 'Camera Permission Denied',
        message:
            result.message ?? 'Camera access is required for video features.',
      );

      if (openSettings) {
        await PermissionManager.openAppSettings();
      }
      return false;
    } else if (result.isError) {
      if (!context.mounted) return false;
      await showErrorDialog(
        context,
        title: 'Permission Error',
        message: result.message ?? 'Failed to request camera permission.',
      );
      return false;
    }

    return false;
  }

  /// Handle photo library permission request with user feedback
  static Future<bool> requestPhotoWithDialog(
    BuildContext context,
  ) async {
    final shouldShowRationale = await _shouldShowRationale(Permission.photos);

    if (shouldShowRationale) {
      if (!context.mounted) return false;
      final userConsent = await showPermissionRationale(
        context,
        title: 'Photo Library Permission Required',
        message: '''
This app needs access to your photo library to select images and videos.''',
      );

      if (!userConsent) return false;
    }

    final result = await PermissionManager.requestPhotoPermission();

    if (result.isGranted) {
      return true;
    } else if (result.isPermanentlyDenied) {
      if (!context.mounted) return false;
      final openSettings = await showPermanentlyDeniedDialog(
        context,
        title: 'Photo Library Permission Denied',
        message: result.message ?? 'Photo library access is required.',
      );

      if (openSettings) {
        await PermissionManager.openAppSettings();
      }
      return false;
    } else if (result.isError) {
      if (!context.mounted) return false;
      await showErrorDialog(
        context,
        title: 'Permission Error',
        message:
            result.message ?? 'Failed to request photo library permission.',
      );
      return false;
    }

    return false;
  }

  /// Request all chat permissions with comprehensive error handling
  static Future<ChatPermissionDialogResult> requestChatPermissionsWithDialog(
    BuildContext context,
  ) async {
    AppLogger.debug('Requesting all chat permissions with dialogs');

    // Show initial rationale for all permissions
    final userConsent = await showPermissionRationale(
      context,
      title: 'Permissions Required',
      message: '''
This app needs several permissions to provide the full chat experience:\n\n'''
          '• Microphone: For voice messages\n'
          '• Camera: For video recording\n'
          '• Photo Library: For sharing media\n'
          '• Storage: For saving files',
    );

    if (!userConsent) {
      return const ChatPermissionDialogResult(
        success: false,
        userCancelled: true,
      );
    }

    final result = await PermissionManager.requestChatPermissions();

    if (result.allGranted) {
      return const ChatPermissionDialogResult(success: true);
    }

    // Handle denied permissions
    if (result.hasAnyPermanentlyDenied) {
      final messages = result.deniedPermissionMessages;
      if (!context.mounted) {
        return ChatPermissionDialogResult(
        success: false,
        result: result,
      );
      }
      final openSettings = await showPermanentlyDeniedDialog(
        context,
        title: 'Permissions Required',
        message: 'Some permissions were denied:\n${messages.join('\n')}',
      );

      if (openSettings) {
        await PermissionManager.openAppSettings();
      }

      return ChatPermissionDialogResult(
        success: false,
        result: result,
      );
    }

    return ChatPermissionDialogResult(
      success: false,
      result: result,
    );
  }

  /// Check if we should show permission rationale
  static Future<bool> _shouldShowRationale(Permission permission) async {
    // On iOS, we don't have shouldShowRequestPermissionRationale
    // On Android, check if we should show rationale
    try {
      final status = await permission.status;
      return status.isDenied && !status.isPermanentlyDenied;
    } catch (e) {
      AppLogger.error('Error checking permission rationale', 'PERMISSION', e);
      return false;
    }
  }
}

/// Result of requesting chat permissions with dialogs
class ChatPermissionDialogResult {
  const ChatPermissionDialogResult({
    required this.success,
    this.userCancelled = false,
    this.result,
  });

  final bool success;
  final bool userCancelled;
  final ChatPermissionResult? result;

  bool get hasPartialPermissions =>
      result != null && !result!.allGranted && !userCancelled;
}
