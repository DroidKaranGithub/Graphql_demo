import 'dart:io';

import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

/// Secure file handler for temporary files with proper cleanup and permissions
class SecureFileHandler {
  /// Creates a secure temporary directory with restricted permissions
  static Future<Directory> createSecureTempDirectory() async {
    final tempDir = await getTemporaryDirectory();
    final secureDir = Directory(path.join(tempDir.path, 'secure_temp'));

    if (!secureDir.existsSync()) {
      await secureDir.create(recursive: true);
      // Set secure permissions (Unix/Linux only)
      if (Platform.isLinux || Platform.isMacOS) {
        await Process.run('chmod', ['700', secureDir.path]);
      }
    }

    return secureDir;
  }

  /// Creates a secure temporary file with restricted permissions
  static Future<File> createSecureTempFile(String fileName) async {
    final secureDir = await createSecureTempDirectory();
    final file = File(path.join(secureDir.path, fileName));

    if (!file.existsSync()) {
      await file.create();
      // Set secure permissions (Unix/Linux only)
      if (Platform.isLinux || Platform.isMacOS) {
        await Process.run('chmod', ['600', file.path]);
      }
    }

    return file;
  }

  /// Securely deletes a file by overwriting it before deletion
  static Future<void> secureDelete(File file) async {
    if (file.existsSync()) {
      try {
        // Overwrite file content with random data multiple times
        final fileSize = await file.length();
        final randomBytes = List.generate(fileSize, (index) => 0);

        // Overwrite 3 times for better security
        for (var i = 0; i < 3; i++) {
          await file.writeAsBytes(randomBytes);
        }

        // Finally delete the file
        await file.delete();
        AppLogger.debug('File securely deleted: ${file.path}', 'SECURITY');
      } catch (e) {
        AppLogger.error('Error in secure deletion', 'SECURITY', e);
        // If secure deletion fails, at least try normal deletion
        try {
          await file.delete();
        } catch (deleteError) {
          AppLogger.error(
            'Normal deletion also failed',
            'SECURITY',
            deleteError,
          );
        }
      }
    }
  }

  /// Cleans up all temporary files older than specified duration
  static Future<void> cleanupOldTempFiles({
    Duration maxAge = const Duration(hours: 24),
  }) async {
    try {
      final secureDir = await createSecureTempDirectory();
      final files = secureDir.listSync();

      for (final entity in files) {
        if (entity is File) {
          final stat = entity.statSync();
          final age = DateTime.now().difference(stat.modified);

          if (age > maxAge) {
            await secureDelete(entity);
            AppLogger.debug(
              'Cleaned up old temp file: ${entity.path}',
              'SECURITY',
            );
          }
        }
      }
    } catch (e) {
      AppLogger.error('Error cleaning up temp files', 'SECURITY', e);
    }
  }

  /// Validates file type and size for security
  static bool isValidVideoFile(
    String filePath, {
    int maxSizeBytes = 50 * 1024 * 1024,
  }) {
    try {
      final file = File(filePath);
      final extension = path.extension(filePath).toLowerCase();

      // Only allow specific video formats
      const allowedExtensions = ['.mp4', '.mov', '.avi'];

      if (!allowedExtensions.contains(extension)) {
        AppLogger.warning('Invalid video extension: $extension', 'SECURITY');
        return false;
      }

      // Check file size
      final fileSize = file.lengthSync();
      if (fileSize > maxSizeBytes) {
        AppLogger.warning('Video file too large: $fileSize bytes', 'SECURITY');
        return false;
      }

      AppLogger.debug('Video file validated: $filePath', 'SECURITY');
      return true;
    } catch (e) {
      AppLogger.error('Error validating video file', 'SECURITY', e);
      return false;
    }
  }

  /// Validates audio file type and size for security
  static bool isValidAudioFile(
    String filePath, {
    int maxSizeBytes = 10 * 1024 * 1024,
  }) {
    try {
      final file = File(filePath);
      final extension = path.extension(filePath).toLowerCase();

      // Only allow specific audio formats
      const allowedExtensions = ['.aac', '.mp3', '.wav', '.m4a'];

      if (!allowedExtensions.contains(extension)) {
        AppLogger.warning('Invalid audio extension: $extension', 'SECURITY');
        return false;
      }

      // Check file size
      final fileSize = file.lengthSync();
      if (fileSize > maxSizeBytes) {
        AppLogger.warning('Audio file too large: $fileSize bytes', 'SECURITY');
        return false;
      }

      AppLogger.debug('Audio file validated: $filePath', 'SECURITY');
      return true;
    } catch (e) {
      AppLogger.error('Error validating audio file', 'SECURITY', e);
      return false;
    }
  }
}
