import 'package:flutter_avatar_connex/features/dashboard/dashboard_state.dart';
import 'package:flutter_avatar_connex/models/category_response_list/category_response_list.dart';
import 'package:flutter_avatar_connex/services/graphql_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DashBoardViewModel extends StateNotifier<DashBoardState> {
  DashBoardViewModel(this._graphQLService) : super(const DashBoardState());

  final GraphQLService _graphQLService;
  
  
  void init() {
    getCategoryList();
  }

  void changeIndex(int index) {
    state = state.copyWith(currentIndex: index);
  }

  Future<CategoryResponseList> getCategoryList() async {
    return _graphQLService.getCategoryList();
  }
}

final dashboardViewModelProvider =
    StateNotifierProvider<DashBoardViewModel, DashBoardState>((ref) {
  final graphQLService = ref.watch(graphqlServiceProvider);
  return DashBoardViewModel(graphQLService);
});
