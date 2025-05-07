import 'package:flutter_avatar_connex/features/dashboard/dashboard_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DashBoardViewModel extends StateNotifier<DashBoardState> {
  DashBoardViewModel() : super(const DashBoardState());

  void changeIndex(int index) {
    state = state.copyWith(currentIndex: index);
  }
}

final dashboardViewModelProvider =
    StateNotifierProvider<DashBoardViewModel, DashBoardState>((ref) {
  return DashBoardViewModel();
});
