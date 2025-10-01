import 'package:flutter_avatar_connex/models/get_my_subscriptions/get_my_subscriptions.dart';

class ManageSubscriptionState {
  const ManageSubscriptionState({
    this.isLoading = false,
    this.subscriptionList = const [],
  });
  final bool isLoading;
  final List<Subscription> subscriptionList;
  ManageSubscriptionState copyWith({
    bool? isLoading,
    List<Subscription>? subscriptionList,
  }) {
    return ManageSubscriptionState(
      isLoading: isLoading ?? this.isLoading,
      subscriptionList: subscriptionList ?? this.subscriptionList,
    );
  }
}
