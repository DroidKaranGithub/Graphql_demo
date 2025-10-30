import 'dart:developer';

import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final notificationReadStatusProvider =
    StateNotifierProvider<NotificationReadStatusController, bool?>((ref) {
  return NotificationReadStatusController(
    ref.read(
      secureTokenStorageServiceProvider,
    ),
  );
});

class NotificationReadStatusController extends StateNotifier<bool?> {
  NotificationReadStatusController(
    this._storage,
  ) : super(null) {
    _init();
  }

  final SecureTokenStorageService _storage;
  bool isStatusRead = false;
  Future<void> _init() async {
    try {
      state = await _storage.getNotificationReadStatus();
    } catch (_) {
      state = null;
    }
  }

  Future<void> markUnread() async {
    state = true; // <-- triggers rebuild
    log('Notification read status stored securely-> $state');
    await _storage.storeNotificationReadStatus(isNewUnRead: true);
  }

  Future<void> markRead() async {
    state = false; // <-- triggers rebuild
    log('Notification read status stored securely-> $state');
    await _storage.storeNotificationReadStatus(isNewUnRead: false);
  }
}
