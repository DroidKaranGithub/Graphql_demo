import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/notification_page/notification_state.dart';
import 'package:flutter_avatar_connex/router/app_router.dart';
import 'package:flutter_avatar_connex/services/graphql_notification_service.dart';
import 'package:flutter_avatar_connex/utils/error_alertdialog_box.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NotificationViewModel extends StateNotifier<NotificationState> {
  NotificationViewModel(
    this._graphQLNotificationService,
  ) : super(const NotificationState());

  final GraphQlNotificationService _graphQLNotificationService;

  Future<void> init() async {
    state = state.copyWith(
      isLoading: true,
    );
    await getNotificationList();
  }

  Future<void> getNotificationList() async {
    state = state.copyWith(isLoading: true);
    try {
      final result = await _graphQLNotificationService.getNotificationList();
      state = state.copyWith(
        newNotificationList: result?.getNotificationList.notifications ?? [],
      );
    } catch (e) {
      AppLogger.error('Error fetching NotificationList: $e');
      await showDialog<void>(
        context: navigatorKey.currentContext!,
        builder: (context) => ErrorAlertDialog(
          title: 'Notifications',
          message: e.toString(),
        ),
      );
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> getNotificationMarkRead() async {
    try {
      final response =
          await _graphQLNotificationService.markNotificationReadAPI();
      AppLogger.info(
        'ViewModel RESPONSE getNotificationMarkRead: $response',
      );
      // if (response?.markAllNotificationsAsRead ?? false) {
      //   await globalContainer
      //       .read(notificationReadStatusProvider.notifier)
      //       .markRead();
      // }
    } catch (e) {
      AppLogger.error('Error fetching NotificationList: $e');
      await showDialog<void>(
        context: navigatorKey.currentContext!,
        builder: (context) => ErrorAlertDialog(
          title: 'Notifications',
          message: e.toString(),
        ),
      );
    } finally {
      state = state.copyWith(
        isLoading: false,
      );
    }
  }
}

final notificationViewModelProvider =
    StateNotifierProvider.autoDispose<NotificationViewModel, NotificationState>(
        (ref) {
  final graphQLNotificationService =
      ref.read(graphqlNotificationServiceProvider);
  return NotificationViewModel(graphQLNotificationService)..init();
});
