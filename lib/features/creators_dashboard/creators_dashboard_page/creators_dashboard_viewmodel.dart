import 'package:flutter_avatar_connex/features/creators_dashboard/creators_dashboard_page/creators_dashboard_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CreatorsDashboardViewmodel extends StateNotifier<CreatorsDashboardState> {
  CreatorsDashboardViewmodel() : super(const CreatorsDashboardState());

  void toggleUpDown() {
    state = state.copyWith(
      isToggleUp: !state.isToggleUp,
    );
  }
}

final creatorsDashboardViewmodelProvider =
    StateNotifierProvider<CreatorsDashboardViewmodel, CreatorsDashboardState>(
  (ref) => CreatorsDashboardViewmodel(),
);
