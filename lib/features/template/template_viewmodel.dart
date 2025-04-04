import 'package:flutter_avatar_connex/features/template/template_state.dart';
import 'package:flutter_avatar_connex/repositories/template/template_repository.dart';
import 'package:flutter_avatar_connex/repositories/template/template_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TemplateViewModel extends StateNotifier<TemplateState> {
  TemplateViewModel(this._repository) : super(const TemplateState(count: 0)) {
    _loadCount();
  }
  final TemplateRepository _repository;

  Future<void> _loadCount() async {
    state = state.copyWith(isLoading: true);
    try {
      final count = await _repository.getCount();
      state = state.copyWith(count: count, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> increment() async {
    state = state.copyWith(isLoading: true);
    try {
      final newCount = await _repository.incrementCount();
      state = state.copyWith(count: newCount, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> decrement() async {
    state = state.copyWith(isLoading: true);
    try {
      final newCount = await _repository.decrementCount();
      state = state.copyWith(count: newCount, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }
}

final templateViewModelProvider =
    StateNotifierProvider<TemplateViewModel, TemplateState>((ref) {
  final repository = ref.watch(templateRepositoryProvider);
  return TemplateViewModel(repository);
});
