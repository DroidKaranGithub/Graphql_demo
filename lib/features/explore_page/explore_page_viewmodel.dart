import 'package:flutter_avatar_connex/features/explore_page/explore_page_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ExplorePageViewModel extends StateNotifier<ExplorePageState> {
  ExplorePageViewModel() : super(ExplorePageState());

  void changeCategoryIndex(int index) {
    state = state.copyWith(selectedCategoryIndex: index);
  }
}

final explorePageViewModelProvider =
    StateNotifierProvider<ExplorePageViewModel, ExplorePageState>((ref) {
  return ExplorePageViewModel();
});
