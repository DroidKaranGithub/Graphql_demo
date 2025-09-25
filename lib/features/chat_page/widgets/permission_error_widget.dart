import 'package:flutter/material.dart';

import 'package:flutter_avatar_connex/core/permissions/permission_dialog_helper.dart';
import 'package:flutter_avatar_connex/core/permissions/permission_manager.dart';

/// Widget to display permission errors and handle user actions
class PermissionErrorWidget extends StatelessWidget {
  const PermissionErrorWidget({
    required this.errorMessage,
    required this.onRetry,
    required this.onDismiss,
    super.key,
  });

  final String errorMessage;
  final VoidCallback onRetry;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        border: Border.all(color: Colors.red.shade200),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.error_outline,
                color: Colors.red.shade600,
                size: 20,
              ),
              const SizedBox(width: 8),
              const Text(
                'Permission Required',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: onDismiss,
                icon: const Icon(Icons.close, size: 18),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(
                  minWidth: 24,
                  minHeight: 24,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            errorMessage,
            style: const TextStyle(fontSize: 14),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () async {
                  final opened = await PermissionManager.openAppSettings();
                  if (!opened && context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        behavior: SnackBarBehavior.floating,
                        content: Text(
                          'Could not open settings. Please open manually.',
                        ),
                      ),
                    );
                  }
                },
                child: const Text('Open Settings'),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: onRetry,
                child: const Text('Try Again'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Widget for microphone permission specifically
class MicrophonePermissionWidget extends StatelessWidget {
  const MicrophonePermissionWidget({
    required this.onPermissionGranted,
    super.key,
  });

  final VoidCallback onPermissionGranted;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        border: Border.all(color: Colors.orange.shade200),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.mic_off,
            size: 48,
            color: Colors.orange.shade600,
          ),
          const SizedBox(height: 16),
          const Text(
            'Microphone Permission Required',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const Text(
            'To send voice messages, please grant microphone permission.',
            style: TextStyle(fontSize: 14),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () async {
              final granted =
                  await PermissionDialogHelper.requestMicrophoneWithDialog(
                      context,);
              if (granted) {
                onPermissionGranted();
              }
            },
            icon: const Icon(Icons.mic),
            label: const Text('Grant Permission'),
          ),
        ],
      ),
    );
  }
}

/// Widget to show when recording is disabled due to permissions
class RecordingDisabledWidget extends StatelessWidget {
  const RecordingDisabledWidget({
    required this.message,
    required this.onTryAgain,
    super.key,
  });

  final String message;
  final VoidCallback onTryAgain;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.mic_off,
            size: 16,
            color: Colors.grey.shade600,
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              message,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade700,
              ),
            ),
          ),
          const SizedBox(width: 8),
          TextButton(
            onPressed: onTryAgain,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Text(
              'Enable',
              style: TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}
