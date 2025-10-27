import 'package:flutter_avatar_connex/features/dashboard/graphql/queries/login_user_data.graphql.dart';

class DashBoardState {
  const DashBoardState({
    this.currentIndex = 0,
    this.newLoginUserData,
  });

  final int currentIndex;
  final Query$Me$me? newLoginUserData;

  DashBoardState copyWith({
    int? currentIndex,
    Query$Me$me? newLoginUserData,
  }) {
    return DashBoardState(
      currentIndex: currentIndex ?? this.currentIndex,
      newLoginUserData: newLoginUserData ?? this.newLoginUserData,
    );
  }
}
