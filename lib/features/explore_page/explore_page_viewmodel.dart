import 'package:flutter_avatar_connex/features/explore_page/explore_page_state.dart';
import 'package:flutter_avatar_connex/features/explore_page/model/mock_data_list.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ExplorePageViewModel extends StateNotifier<ExplorePageState> {
  ExplorePageViewModel()
      : super(
          ExplorePageState(
            popularList: [
              MockDataList(
                image: ImageConst.demoImage1Logo,
                name: 'Jess Williams',
                name1: '@jesswilliams',
              ),
              MockDataList(
                image: ImageConst.monica,
                name: 'Monica Green',
                name1: '@monicareen',
              ),
              MockDataList(
                image: ImageConst.kylie,
                name: 'Kylie Ross',
                name1: '@kylieross',
              ),
              MockDataList(
                image: ImageConst.brianne,
                name: 'Brianne Thomas',
                name1: '@briannethomas',
              ),
            ],
          ),
        );

  void toggleFavorite(int index) {
    final updatedList = List<MockDataList>.from(state.popularList);
    final item = updatedList[index];
    updatedList[index] = item.copyWith(isFavorite: !item.isFavorite);
    state = state.copyWith(popularList: updatedList);
  }

  void changeCategoryIndex(int index) {
    state = state.copyWith(
      popularList: state.popularList,
      selectedCategoryIndex: index,
    );
  }
}

final explorePageViewModelProvider =
    StateNotifierProvider<ExplorePageViewModel, ExplorePageState>((ref) {
  return ExplorePageViewModel();
});
