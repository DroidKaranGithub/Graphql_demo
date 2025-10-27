import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/dashboard/graphql/queries/login_user_data.graphql.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Service for securely storing and managing JWT tokens
class SecureTokenStorageService {
  SecureTokenStorageService(this._secureStorage);

  final FlutterSecureStorage _secureStorage;

  // Storage keys
  static const String _accessTokenKey = 'jwt_access_token';
  static const String _firebaseTokenKey = '_firebaseTokenKey';
  static const String _refreshTokenKey = 'jwt_refresh_token';
  static const String _tokenExpiryKey = 'jwt_token_expiry';
  static const String _userDataKey = 'user_data';
  static const String _notificationReadStatusKey = '_notificationReadStatusKey';

  /// Store JWT token securely with expiration
  Future<void> storeToken({
    required String accessToken,
    String? refreshToken,
    DateTime? expiresAt,
  }) async {
    try {
      await _secureStorage.write(key: _accessTokenKey, value: accessToken);

      if (refreshToken != null) {
        await _secureStorage.write(key: _refreshTokenKey, value: refreshToken);
      }

      if (expiresAt != null) {
        await _secureStorage.write(
          key: _tokenExpiryKey,
          value: expiresAt.millisecondsSinceEpoch.toString(),
        );
      }

      log('JWT token stored securely');
    } catch (e) {
      log('Error storing token: $e');
      rethrow;
    }
  }

  /// Store FCM token securely with expiration
  Future<void> storeFcmToken({required String fcmToken}) async {
    try {
      await _secureStorage.write(key: _firebaseTokenKey, value: fcmToken);
      log('FCM token stored securely');
    } catch (e) {
      log('Error storing token: $e');
      rethrow;
    }
  }

  /// Retrieve FCM token if valid and not expired
  Future<String?> getFcmToken() async {
    try {
      final token = await _secureStorage.read(key: _firebaseTokenKey);

      if (token == null) return null;
      return token;
    } catch (e) {
      log('Error retrieving access token: $e');
      return null;
    }
  }

  /// Retrieve access token if valid and not expired
  Future<String?> getAccessToken() async {
    try {
      final token = await _secureStorage.read(key: _accessTokenKey);

      if (token == null) return null;

      // Check if token is expired
      if (await isTokenExpired()) {
        log('Access token expired, clearing storage');
        await clearTokens();
        return null;
      }

      return token;
    } catch (e) {
      log('Error retrieving access token: $e');
      return null;
    }
  }

  /// Retrieve refresh token
  Future<String?> getRefreshToken() async {
    try {
      return await _secureStorage.read(key: _refreshTokenKey);
    } catch (e) {
      log('Error retrieving refresh token: $e');
      return null;
    }
  }

  /// Check if stored token is expired
  Future<bool> isTokenExpired() async {
    try {
      final expiryString = await _secureStorage.read(key: _tokenExpiryKey);

      if (expiryString == null) return false; // No expiry set

      final expiryTimestamp = int.tryParse(expiryString);
      if (expiryTimestamp == null) return false;

      final expiryDate = DateTime.fromMillisecondsSinceEpoch(expiryTimestamp);
      final now = DateTime.now();

      // Consider expired if within 5 minutes of expiry (buffer time)
      final isExpired = now.isAfter(
        expiryDate.subtract(const Duration(minutes: 5)),
      );

      return isExpired;
    } catch (e) {
      log('Error checking token expiry: $e');
      return true; // Assume expired on error
    }
  }

  /// Store user data securely
  Future<void> storeUserData(Query$Me$me userData) async {
    try {
      final jsonString = jsonEncode(userData);
      await _secureStorage.write(key: _userDataKey, value: jsonString);
      log('User data stored securely');
    } catch (e) {
      log('Error storing user data: $e');
      rethrow;
    }
  }

  Future<Query$Me$me?> getUserData() async {
    debugPrint('LOGIN USER DATA WILL UPDATE OR NOT.');
    final jsonString = await _secureStorage.read(key: _userDataKey);
    if (jsonString == null || jsonString.isEmpty) {
      throw StateError('No user data stored');
    }
    try {
      final map = jsonDecode(jsonString) as Map<String, dynamic>;
      return Query$Me$me.fromJson(map);
    } catch (e) {
      log('Error parsing user data: $e');
      throw const FormatException('Corrupt user data');
    }
  }

  Future<void> updateUserType(String newUserType) async {
    try {
      // Step 1: Read existing JSON
      final jsonString = await _secureStorage.read(key: _userDataKey);

      if (jsonString == null || jsonString.isEmpty) {
        throw StateError('No user data stored');
      }

      // Step 2: Parse into model
      final map = jsonDecode(jsonString) as Map<String, dynamic>;
      final currentUser = Query$Me$me.fromJson(map);

      // Step 3: Update userType
      final updatedUser = currentUser.copyWith(userType: newUserType);

      // Step 4: Save updated JSON
      final updatedJson = jsonEncode(updatedUser.toJson());
      await _secureStorage.write(key: _userDataKey, value: updatedJson);

      log('User type updated successfully to $newUserType');
    } catch (e) {
      log('Error updating userType: $e');
      rethrow;
    }
  }

  /// Store FCM Notification read status
  Future<void> storeNotificationReadStatus({required bool isNewUnRead}) async {
    try {
      await _secureStorage.write(
        key: _notificationReadStatusKey,
        value: isNewUnRead.toString(), // convert bool -> String
      );
      log('Notification read status stored securely');
    } catch (e) {
      log('Error storing notification read status: $e');
      rethrow;
    }
  }

  Future<bool> getNotificationReadStatus() async {
    try {
      final value = await _secureStorage.read(key: _notificationReadStatusKey);
      if (value == null) return false; // default if not set
      return value.toLowerCase() == 'true'; // convert String -> bool
    } catch (e) {
      log('Error reading notification read status: $e');
      return false;
    }
  }

  /// Check if user has valid stored session
  Future<bool> hasValidSession() async {
    try {
      final token = await getAccessToken();
      return token != null;
    } catch (e) {
      log('Error checking session validity: $e');
      return false;
    }
  }

  /// Clear all stored tokens and user data
  Future<void> clearTokens() async {
    try {
      await Future.wait([
        _secureStorage.delete(key: _accessTokenKey),
        _secureStorage.delete(key: _refreshTokenKey),
        _secureStorage.delete(key: _tokenExpiryKey),
        _secureStorage.delete(key: _userDataKey),
        _secureStorage.delete(key: _firebaseTokenKey),
      ]);
      log('All tokens and user data cleared');
    } catch (e) {
      log('Error clearing tokens: $e');
      rethrow;
    }
  }

  /// Update access token (for refresh scenarios)
  Future<void> updateAccessToken({
    required String accessToken,
    DateTime? expiresAt,
  }) async {
    try {
      await _secureStorage.write(key: _accessTokenKey, value: accessToken);

      if (expiresAt != null) {
        await _secureStorage.write(
          key: _tokenExpiryKey,
          value: expiresAt.millisecondsSinceEpoch.toString(),
        );
      }

      log('Access token updated');
    } catch (e) {
      log('Error updating access token: $e');
      rethrow;
    }
  }
}

// Provider for SecureTokenStorageService
final secureTokenStorageServiceProvider =
    Provider<SecureTokenStorageService>((ref) {
  const secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  return SecureTokenStorageService(secureStorage);
});
