import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/notification_page/notification_widget/notification_list.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NotificationPage extends ConsumerWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const Scaffold(
      body: NotificationListWidget(),
    );
  }
}
