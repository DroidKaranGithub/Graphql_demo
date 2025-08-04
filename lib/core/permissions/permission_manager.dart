import 'dart:io';

import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:permission_handler/permission_handler.dart';

/// Comprehensive permission management system
class PermissionManager {
  static final Map<Permission, String> _permissionMessages = {
    Permission.microphone: 'Microphone access is required for voice messages',
    Permission.camera: 'Camera access is required for video recording',
    Permission.photos: 'Photo library access is required for media selection',
    Permission.storage: 'Storage access is required for saving files',
    Permission.notification: 'Notification permission is required for alerts',
  };

  /// Request a single permission with proper error handling
  static Future<PermissionResult> requestPermission(
    Permission permission, {
    bool showRationale = true,
  }) async {
    try {
      AppLogger.debug('Requesting permission: $permission');
      
      final status = await permission.status;
      
      // Permission already granted
      if (status.isGranted) {
        AppLogger.debug('Permission already granted: $permission');
        return PermissionResult.granted();
      }
      
      // Permission permanently denied
      if (status.isPermanentlyDenied) {
        AppLogger.warning('Permission permanently denied: $permission');
        return PermissionResult.permanentlyDenied(
          _permissionMessages[permission] ?? 'Permission required',
        );
      }
      
      // Request permission
      final result = await permission.request();
      
      if (result.isGranted) {
        AppLogger.debug('Permission granted: $permission');
        return PermissionResult.granted();
      } else if (result.isPermanentlyDenied) {
        AppLogger.warning('Permission permanently denied after request: $permission');
        return PermissionResult.permanentlyDenied(
          _permissionMessages[permission] ?? 'Permission required',
        );
      } else {
        AppLogger.warning('Permission denied: $permission');
        return PermissionResult.denied(
          _permissionMessages[permission] ?? 'Permission required',
        );
      }
    } catch (e) {
      AppLogger.error('Error requesting permission', 'PERMISSION', e);
      return PermissionResult.error(
        'Failed to request permission: $e',
      );
    }
  }

  /// Request multiple permissions at once
  static Future<Map<Permission, PermissionResult>> requestMultiplePermissions(
    List<Permission> permissions,
  ) async {
    final results = <Permission, PermissionResult>{};
    
    for (final permission in permissions) {
      results[permission] = await requestPermission(permission);
    }
    
    return results;
  }

  /// Check if permission is granted without requesting it
  static Future<bool> isPermissionGranted(Permission permission) async {
    try {
      final status = await permission.status;
      return status.isGranted;
    } catch (e) {
      AppLogger.error('Error checking permission status', 'PERMISSION', e);
      return false;
    }
  }

  /// Get permission status with detailed information
  static Future<PermissionStatusInfo> getPermissionStatus(
    Permission permission,
  ) async {
    try {
      final status = await permission.status;
      
      return PermissionStatusInfo(
        permission: permission,
        status: status,
        message: _permissionMessages[permission] ?? 'Permission required',
      );
    } catch (e) {
      AppLogger.error('Error getting permission status', 'PERMISSION', e);
      return PermissionStatusInfo(
        permission: permission,
        status: PermissionStatus.denied,
        message: 'Error checking permission',
      );
    }
  }

  /// Open app settings for manual permission management
  static Future<bool> openAppSettings() async {
    try {
      AppLogger.debug('Opening app settings for permission management');
      return await openAppSettings();
    } catch (e) {
      AppLogger.error('Error opening app settings', 'PERMISSION', e);
      return false;
    }
  }

  /// Request microphone permission specifically for audio recording
  static Future<PermissionResult> requestMicrophonePermission() async {
    return requestPermission(Permission.microphone);
  }

  /// Request camera permission for video recording
  static Future<PermissionResult> requestCameraPermission() async {
    return requestPermission(Permission.camera);
  }

  /// Request photo library permission for media selection
  static Future<PermissionResult> requestPhotoPermission() async {
    // Use appropriate permission based on platform
    if (Platform.isIOS) {
      return requestPermission(Permission.photos);
    } else {
      // For Android 13+, use specific media permissions
      return requestPermission(Permission.photos);
    }
  }

  /// Request storage permission for file operations
  static Future<PermissionResult> requestStoragePermission() async {
    if (Platform.isAndroid) {
      return requestPermission(Permission.storage);
    }
    // iOS doesn't require explicit storage permission
    return PermissionResult.granted();
  }

  /// Request notification permission
  static Future<PermissionResult> requestNotificationPermission() async {
    return requestPermission(Permission.notification);
  }

  /// Request all permissions needed for chat functionality
  static Future<ChatPermissionResult> requestChatPermissions() async {
    AppLogger.debug('Requesting chat permissions');
    
    final micResult = await requestMicrophonePermission();
    final cameraResult = await requestCameraPermission();
    final photoResult = await requestPhotoPermission();
    final storageResult = await requestStoragePermission();
    
    return ChatPermissionResult(
      microphone: micResult,
      camera: cameraResult,
      photos: photoResult,
      storage: storageResult,
    );
  }
}

/// Result of a permission request
class PermissionResult {

  factory PermissionResult.granted() => const PermissionResult._(
        isGranted: true,
        isDenied: false,
        isPermanentlyDenied: false,
        isError: false,
      );

  factory PermissionResult.denied(String message) => PermissionResult._(
        isGranted: false,
        isDenied: true,
        isPermanentlyDenied: false,
        isError: false,
        message: message,
      );

  factory PermissionResult.permanentlyDenied(String message) => 
      PermissionResult._(
        isGranted: false,
        isDenied: true,
        isPermanentlyDenied: true,
        isError: false,
        message: message,
      );

  factory PermissionResult.error(String message) => PermissionResult._(
        isGranted: false,
        isDenied: false,
        isPermanentlyDenied: false,
        isError: true,
        message: message,
      );
  const PermissionResult._({
    required this.isGranted,
    required this.isDenied,
    required this.isPermanentlyDenied,
    required this.isError,
    this.message,
  });

  final bool isGranted;
  final bool isDenied;
  final bool isPermanentlyDenied;
  final bool isError;
  final String? message;

  bool get requiresUserAction => isPermanentlyDenied || isError;
}

/// Detailed permission status information
class PermissionStatusInfo {
  const PermissionStatusInfo({
    required this.permission,
    required this.status,
    required this.message,
  });

  final Permission permission;
  final PermissionStatus status;
  final String message;

  bool get isGranted => status.isGranted;
  bool get isDenied => status.isDenied;
  bool get isPermanentlyDenied => status.isPermanentlyDenied;
}

/// Result of requesting all chat-related permissions
class ChatPermissionResult {
  const ChatPermissionResult({
    required this.microphone,
    required this.camera,
    required this.photos,
    required this.storage,
  });

  final PermissionResult microphone;
  final PermissionResult camera;
  final PermissionResult photos;
  final PermissionResult storage;

  bool get allGranted => 
      microphone.isGranted && 
      camera.isGranted && 
      photos.isGranted && 
      storage.isGranted;

  bool get hasAnyDenied => 
      microphone.isDenied || 
      camera.isDenied || 
      photos.isDenied || 
      storage.isDenied;

  bool get hasAnyPermanentlyDenied => 
      microphone.isPermanentlyDenied || 
      camera.isPermanentlyDenied || 
      photos.isPermanentlyDenied || 
      storage.isPermanentlyDenied;

  List<String> get deniedPermissionMessages {
    final messages = <String>[];
    if (microphone.isDenied && microphone.message != null) {
      messages.add(microphone.message!);
    }
    if (camera.isDenied && camera.message != null) {
      messages.add(camera.message!);
    }
    if (photos.isDenied && photos.message != null) {
      messages.add(photos.message!);
    }
    if (storage.isDenied && storage.message != null) {
      messages.add(storage.message!);
    }
    return messages;
  }
}
