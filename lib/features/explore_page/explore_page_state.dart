import 'package:flutter_avatar_connex/features/explore_page/model/mock_data_list.dart';

class ExplorePageState {
  ExplorePageState({
    this.popularList = const [],
    this.selectedCategoryIndex = 0,
  });
  final List<MockDataList> popularList;
  final int selectedCategoryIndex;

  ExplorePageState copyWith({
    int? selectedCategoryIndex, required List<MockDataList> popularList,
  }) {
    return ExplorePageState(
      popularList: popularList ?? this.popularList,
      selectedCategoryIndex:
          selectedCategoryIndex ?? this.selectedCategoryIndex,
    );
  }
}
