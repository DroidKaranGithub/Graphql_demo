import 'package:flutter_avatar_connex/features/dashboard/graphql/queries/login_user_data.graphql.dart';

class AfterLoginPageState {
  const AfterLoginPageState({
    this.isLoading = false,
    this.newLoginUserData,
  });

  final bool isLoading;
  final Query$Me$me? newLoginUserData;

  AfterLoginPageState copyWith({
    bool? isLoading,
    Query$Me$me? newLoginUserData,
  }) {
    return AfterLoginPageState(
      isLoading: isLoading ?? this.isLoading,
      newLoginUserData: newLoginUserData ?? this.newLoginUserData,
    );
  }
}
