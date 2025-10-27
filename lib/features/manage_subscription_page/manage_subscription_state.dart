import 'package:flutter_avatar_connex/features/manage_subscription_page/graphql/queries/get_my_subscriptions.graphql.dart';
import 'package:flutter_avatar_connex/models/get_my_subscriptions/get_my_subscriptions.dart';

class ManageSubscriptionState {
  const ManageSubscriptionState({
    this.isLoading = false,
    this.subscriptionList = const [],
    this.newSubscriptionList = const [],
  });
  final bool isLoading;
  final List<Subscription> subscriptionList;
  final List<Query$GetMySubscriptions$getMySubscriptions$subscriptions>?
      newSubscriptionList;
  ManageSubscriptionState copyWith({
    bool? isLoading,
    List<Subscription>? subscriptionList,
    List<Query$GetMySubscriptions$getMySubscriptions$subscriptions>?
        newSubscriptionList,
  }) {
    return ManageSubscriptionState(
      isLoading: isLoading ?? this.isLoading,
      subscriptionList: subscriptionList ?? this.subscriptionList,
      newSubscriptionList: newSubscriptionList ?? this.newSubscriptionList,
    );
  }
}
