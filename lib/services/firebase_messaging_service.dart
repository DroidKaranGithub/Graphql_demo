import 'dart:developer';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/provider/notification_read_status_provider.dart';
import 'package:flutter_avatar_connex/global_container.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FirebaseMessagingService {
  static final _firebaseMessaging = FirebaseMessaging.instance;
  static final _localNotifications = FlutterLocalNotificationsPlugin();

  /// Call this from bootstrap()
  static Future<void> initialize(
    GlobalKey<NavigatorState> navigatorKey,
    WidgetRef ref,
  ) async {
    // Ask notification permissions (mainly iOS)
    await _firebaseMessaging.requestPermission();

    // Init local notifications
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iOSInit = DarwinInitializationSettings();
    const initSettings = InitializationSettings(
      android: androidInit,
      iOS: iOSInit,
    );

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        AppLogger.info(
          'FIREBASE MESSAGING SERVICE initialize->${response.payload}',
        );
        final payload = response.payload;
        if (payload != null) {
          _handleNotificationTap(payload, navigatorKey);
        }
      },
    );

    // Foreground notifications
    FirebaseMessaging.onMessage.listen((message) {
      _showLocalNotification(message, ref);
    });

    // Terminated state
    await FirebaseMessaging.instance.getInitialMessage().then((message) {
      AppLogger.info('FIREBASE MESSAGING SERVICE getInitialMessage->$message');
      if (message != null) {
        _handleNotificationTap(message.toString(), navigatorKey);
      }
    });

    // Background state
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      _handleNotificationTap(message.toString(), navigatorKey);
      AppLogger.info('FIREBASE MESSAGING SERVICE listen->$message');
    });
  }

  static void _showLocalNotification(
    RemoteMessage message,
    WidgetRef ref,
  ) {
    final notification = message.notification;
    AppLogger.info(
      'FIREBASE MESSAGING showLocalNotification->${message.notification}',
    );
    if (notification == null) return;
    globalContainer.read(notificationReadStatusProvider.notifier).markUnread();
    const androidDetails = AndroidNotificationDetails(
      'default_channel',
      'General Notifications',
      importance: Importance.max,
      priority: Priority.high,
    );
    const details = NotificationDetails(android: androidDetails);

    _localNotifications.show(
      notification.hashCode,
      notification.title,
      notification.body,
      details,
      payload: message.toString(), // custom key from your FCM payload
    );
  }

  static void _handleNotificationTap(
    String? route,
    GlobalKey<NavigatorState> navigatorKey,
  ) {
    log('Tapped on notification -> Navigating to $route');
    // if (route == null || route.isEmpty) return;
    // log('Tapped on notification -> Navigating to $route');

    // final context = navigatorKey.currentContext;
    // if (context != null) {
    //   context.push(route); // use GoRouter navigation
    // }
  }

  static Future<String?> getCurrentToken() async {
    return _firebaseMessaging.getToken();
  }
}
