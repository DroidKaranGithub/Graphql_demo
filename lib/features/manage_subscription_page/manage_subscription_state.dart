import 'package:flutter_avatar_connex/features/manage_subscription_page/graphql/queries/get_my_subscriptions.graphql.dart';

class ManageSubscriptionState {
  const ManageSubscriptionState({
    this.isLoading = false,
    this.newSubscriptionList = const [],
  });
  final bool isLoading;
  final List<Query$GetMySubscriptions$getMySubscriptions$subscriptions>?
      newSubscriptionList;
  ManageSubscriptionState copyWith({
    bool? isLoading,
    List<Query$GetMySubscriptions$getMySubscriptions$subscriptions>?
        newSubscriptionList,
  }) {
    return ManageSubscriptionState(
      isLoading: isLoading ?? this.isLoading,
      newSubscriptionList: newSubscriptionList ?? this.newSubscriptionList,
    );
  }
}
