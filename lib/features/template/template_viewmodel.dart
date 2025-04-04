import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_avatar_connex/repositories/template/template_repository.dart';
import 'package:flutter_avatar_connex/repositories/template/template_repository_impl.dart';

/// 计数器状态
class CounterState {
  const CounterState({
    required this.count,
    this.isLoading = false,
  });

  final int count;
  final bool isLoading;

  CounterState copyWith({
    int? count,
    bool? isLoading,
  }) {
    return CounterState(
      count: count ?? this.count,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

/// 计数器 ViewModel
class TemplateViewModel extends StateNotifier<CounterState> {
  TemplateViewModel(this._repository) : super(const CounterState(count: 0)) {
    _loadCount();
  }
  final TemplateRepository _repository;

  /// 加载计数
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

final templateRepositoryProvider = Provider<TemplateRepository>((ref) {
  return TemplateRepositoryImpl();
});

final templateViewModelProvider =
    StateNotifierProvider<TemplateViewModel, CounterState>((ref) {
  final repository = ref.watch(templateRepositoryProvider);
  return TemplateViewModel(repository);
});
