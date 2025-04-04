import 'dart:async';

import 'package:flutter_avatar_connex/features/template/template_state.dart';
import 'package:flutter_avatar_connex/features/template/template_viewmodel.dart';
import 'package:flutter_avatar_connex/repositories/template/template_repository.dart';
import 'package:flutter_avatar_connex/repositories/template/template_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockTemplateRepository extends Mock implements TemplateRepository {}

void main() {
  late MockTemplateRepository mockRepository;
  late TemplateViewModel viewModel;

  setUp(() {
    mockRepository = MockTemplateRepository();
    when(() => mockRepository.getCount()).thenAnswer((_) async => 5);
    viewModel = TemplateViewModel(mockRepository);
  });

  group('TemplateViewModel', () {
    test('初始化时应该调用 getCount', () async {
      verify(() => mockRepository.getCount()).called(1);
    });

    test('初始状态应该是 isLoading=true', () {
      final newViewModel = TemplateViewModel(mockRepository);
      expect(newViewModel.state.isLoading, true);
    });

    test('加载完成后状态应该更新为正确的计数和 isLoading=false', () async {
      await Future<void>.delayed(const Duration(milliseconds: 150));
      expect(viewModel.state.count, 5);
      expect(viewModel.state.isLoading, false);
    });

    test('increment 应该调用 repository 并更新状态', () async {
      when(() => mockRepository.incrementCount()).thenAnswer((_) async => 6);
      await viewModel.increment();
      verify(() => mockRepository.incrementCount()).called(1);
      expect(viewModel.state.count, 6);
      expect(viewModel.state.isLoading, false);
    });

    test('decrement 应该调用 repository 并更新状态', () async {
      when(() => mockRepository.decrementCount()).thenAnswer((_) async => 4);
      await viewModel.decrement();
      verify(() => mockRepository.decrementCount()).called(1);
      expect(viewModel.state.count, 4);
      expect(viewModel.state.isLoading, false);
    });

    test('当 repository 抛出异常时应该处理错误并设置 isLoading=false', () async {
      when(() => mockRepository.incrementCount()).thenThrow(Exception('测试异常'));
      await viewModel.increment();
      expect(viewModel.state.isLoading, false);
      expect(viewModel.state.count, 5);
    });
  });

  group('templateViewModelProvider', () {
    late ProviderContainer container;
    late MockTemplateRepository mockRepository;

    setUp(() {
      mockRepository = MockTemplateRepository();
      when(() => mockRepository.getCount()).thenAnswer((_) async => 10);

      container = ProviderContainer(
        overrides: [
          templateRepositoryProvider.overrideWithValue(mockRepository),
        ],
      );
    });

    test('should correctly inject repository dependency', () {
      final viewModel = container.read(templateViewModelProvider.notifier);
      viewModel.increment();
      verify(() => mockRepository.incrementCount()).called(1);
    });

    test('should propagate repository changes to state', () async {
      when(() => mockRepository.incrementCount()).thenAnswer((_) async => 42);

      final states = <TemplateState>[];
      final subscription = container.listen<TemplateState>(
        templateViewModelProvider,
        (_, state) => states.add(state),
        fireImmediately: true,
      );

      await container.read(templateViewModelProvider.notifier).increment();

      expect(
        states.any((state) => state.count == 42 && !state.isLoading),
        isTrue,
        reason: 'Provider should propagate repository changes to state',
      );

      subscription.close();
    });

    test('should handle repository dependency override', () async {
      final overriddenRepository = MockTemplateRepository();
      when(() => overriddenRepository.getCount()).thenAnswer((_) async => 999);

      final overriddenContainer = ProviderContainer(
        overrides: [
          templateRepositoryProvider.overrideWithValue(overriddenRepository),
        ],
      );

      final completer = Completer<TemplateState>();
      final subscription = overriddenContainer.listen(
        templateViewModelProvider,
        (previous, next) {
          if (!next.isLoading && next.count == 999) {
            completer.complete(next);
          }
        },
        fireImmediately: true,
      );

      final state = await completer.future.timeout(
        const Duration(seconds: 2),
        onTimeout: () =>
            throw TimeoutException('State was not updated as expected'),
      );

      expect(state.count, 999);

      subscription.close();
      overriddenContainer.dispose();
    });

    tearDown(() {
      container.dispose();
    });
  });
}
