import 'dart:async';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

class FirebaseMessagingService {
  static final FirebaseMessaging _firebaseMessaging =
      FirebaseMessaging.instance;

  static String? _token;
  static String? get token => _token;

  /// Initialize Firebase Messaging
  static Future<void> initialize() async {
    try {
      // Initialize Firebase if not already done
      await Firebase.initializeApp();

      // Request permission for iOS
      if (Platform.isIOS) {
        await _requestPermissionIOS();
      }

      // Get the token
      _token = await _firebaseMessaging.getToken();
      if (kDebugMode) {
        print('FCM Token: $_token');
      }

      // Listen for token refresh
      _firebaseMessaging.onTokenRefresh.listen((newToken) {
        _token = newToken;
        if (kDebugMode) {
          print('FCM Token refreshed: $newToken');
        }
        // Send new token to your server
        _sendTokenToServer(newToken);
      });

      // Handle foreground messages
      FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

      // Handle background messages
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

      // Handle notification taps when app is in background/terminated
      FirebaseMessaging.onMessageOpenedApp.listen(_handleMessageOpenedApp);

      // Handle notification tap when app is terminated and opened by 
      // notification
      final initialMessage = await _firebaseMessaging.getInitialMessage();
      if (initialMessage != null) {
        _handleMessageOpenedApp(initialMessage);
      }

      if (kDebugMode) {
        print('Firebase Messaging initialized successfully');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error initializing Firebase Messaging: $e');
      }
    }
  }

  /// Request permission for iOS
  static Future<void> _requestPermissionIOS() async {
    final settings = await _firebaseMessaging.requestPermission();

    if (kDebugMode) {
      print('User granted permission: ${settings.authorizationStatus}');
    }
  }

  /// Handle foreground messages
  static void _handleForegroundMessage(RemoteMessage message) {
    if (kDebugMode) {
      print('Handling a foreground message: ${message.messageId}');
      print('Message data: ${message.data}');
      print('Message notification: ${message.notification?.title}');
      print('Message notification: ${message.notification?.body}');
    }

    // Show in-app notification or handle as needed
    // You can customize this based on your app's requirements
  }


  /// Handle notification taps
  static void _handleMessageOpenedApp(RemoteMessage message) {
    if (kDebugMode) {
      print('Message clicked: ${message.messageId}');
      print('Message data: ${message.data}');
    }

    // Navigate to specific screen based on message data
    // You can customize navigation logic here
  }

  /// Send token to server
  static Future<void> _sendTokenToServer(String token) async {
    try {
      // Implement your API call to send token to your server
      // Example:
      // await ApiService.sendFCMToken(token);
      
      if (kDebugMode) {
        print('Token sent to server: $token');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error sending token to server: $e');
      }
    }
  }

  /// Subscribe to topic
  static Future<void> subscribeToTopic(String topic) async {
    try {
      await _firebaseMessaging.subscribeToTopic(topic);
      if (kDebugMode) {
        print('Subscribed to topic: $topic');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error subscribing to topic $topic: $e');
      }
    }
  }

  /// Unsubscribe from topic
  static Future<void> unsubscribeFromTopic(String topic) async {
    try {
      await _firebaseMessaging.unsubscribeFromTopic(topic);
      if (kDebugMode) {
        print('Unsubscribed from topic: $topic');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error unsubscribing from topic $topic: $e');
      }
    }
  }

  /// Get current FCM token
  static Future<String?> getCurrentToken() async {
    try {
      return await _firebaseMessaging.getToken();
    } catch (e) {
      if (kDebugMode) {
        print('Error getting FCM token: $e');
      }
      return null;
    }
  }
}

/// Top-level function for background message handling
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  
  if (kDebugMode) {
    print('Handling a background message: ${message.messageId}');
    print('Message data: ${message.data}');
  }

  // Handle background message data
  // This runs in an isolate, so you can't update UI directly
}
