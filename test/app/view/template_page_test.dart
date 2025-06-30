import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/template/template_page.dart';
import 'package:flutter_avatar_connex/features/template/template_state.dart';
import 'package:flutter_avatar_connex/features/template/template_viewmodel.dart';
import 'package:flutter_avatar_connex/repositories/auth/auth_repository.dart';
import 'package:flutter_avatar_connex/repositories/auth/auth_repository_impl.dart';
import 'package:flutter_avatar_connex/repositories/template/template_repository.dart';
import 'package:flutter_avatar_connex/repositories/template/template_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/pump_app.dart';

// Mock classes
class MockTemplateRepository extends Mock implements TemplateRepository {}

class MockAuthRepository extends Mock implements AuthRepository {}

class MockGoRouter extends Mock implements GoRouter {}

void main() {
  late MockTemplateRepository mockRepository;
  late ProviderContainer container;

  setUp(() {
    mockRepository = MockTemplateRepository();

    when(() => mockRepository.getCount()).thenAnswer((_) async => 42);
    when(() => mockRepository.incrementCount()).thenAnswer((_) async => 43);
    when(() => mockRepository.decrementCount()).thenAnswer((_) async => 41);

    final mockAuthRepo = MockAuthRepository();
    when(mockAuthRepo.logout).thenAnswer((_) async {});

    final mockGoRouter = MockGoRouter();
    when(() => mockGoRouter.go(any())).thenReturn(null);

    container = ProviderContainer(
      overrides: [
        templateRepositoryProvider.overrideWithValue(mockRepository),
        authRepositoryProvider.overrideWithValue(mockAuthRepo),
      ],
    );
  });

  tearDown(() {
    container.dispose();
  });

  group('TemplatePage UI Tests', () {
    testWidgets('renders page title correctly', (tester) async {
      const loadedState = TemplateState(count: 42);

      await tester.pumpApp(
        ProviderScope(
          overrides: [
            authRepositoryProvider.overrideWithValue(MockAuthRepository()),
            templateViewModelProvider.overrideWith(
              (ref) => FakeTemplateViewModel(loadedState),
            ),
          ],
          child: const TemplatePage(),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.byKey(const Key('template_page_title')), findsOneWidget);
    });

    testWidgets('renders logout button', (tester) async {
      const loadedState = TemplateState(count: 42);

      await tester.pumpApp(
        ProviderScope(
          overrides: [
            authRepositoryProvider.overrideWithValue(MockAuthRepository()),
            templateViewModelProvider.overrideWith(
              (ref) => FakeTemplateViewModel(loadedState),
            ),
          ],
          child: const TemplatePage(),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.byKey(const Key('logout_button')), findsOneWidget);
    });

    testWidgets('shows loading indicator when isLoading is true',
        (tester) async {
      // Create a ViewModel that always stays in loading state
      const loadingState = TemplateState(isLoading: true, count: 0);

      await tester.pumpApp(
        ProviderScope(
          overrides: [
            templateViewModelProvider.overrideWith(
              (ref) => FakeTemplateViewModel(loadingState),
            ),
            authRepositoryProvider.overrideWithValue(MockAuthRepository()),
          ],
          child: const TemplatePage(),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('shows counter text when loaded', (tester) async {
      const loadedState = TemplateState(count: 42);

      await tester.pumpApp(
        ProviderScope(
          overrides: [
            templateViewModelProvider.overrideWith(
              (ref) => FakeTemplateViewModel(loadedState),
            ),
            authRepositoryProvider.overrideWithValue(MockAuthRepository()),
          ],
          child: const TemplatePage(),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('42'), findsOneWidget);
    });

    testWidgets('tapping increment button calls increment', (tester) async {
      // Create a ViewModel that can track method calls
      final viewModel = TrackingTemplateViewModel(
        const TemplateState(count: 42),
      );

      await tester.pumpApp(
        ProviderScope(
          overrides: [
            templateViewModelProvider.overrideWith(
              (ref) => viewModel,
            ),
            authRepositoryProvider.overrideWithValue(MockAuthRepository()),
          ],
          child: const TemplatePage(),
        ),
      );

      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();

      expect(viewModel.incrementCalled, isTrue);
    });

    testWidgets('tapping decrement button calls decrement', (tester) async {
      // Create a ViewModel that can track method calls
      final viewModel = TrackingTemplateViewModel(
        const TemplateState(count: 42),
      );

      await tester.pumpApp(
        ProviderScope(
          overrides: [
            templateViewModelProvider.overrideWith(
              (ref) => viewModel,
            ),
            authRepositoryProvider.overrideWithValue(MockAuthRepository()),
          ],
          child: const TemplatePage(),
        ),
      );

      await tester.tap(find.byIcon(Icons.remove));
      await tester.pump();

      expect(viewModel.decrementCalled, isTrue);
    });
  });
}

class FakeTemplateViewModel extends TemplateViewModel {
  FakeTemplateViewModel(this._state) : super(MockTemplateRepository()) {
    _loadCount = () async {
      return;
    };
    _loadCount();
  }

  final TemplateState _state;
  late Future<void> Function() _loadCount;

  @override
  TemplateState get state => _state;
}

// ViewModel for tracking method calls
class TrackingTemplateViewModel extends TemplateViewModel {
  TrackingTemplateViewModel(this._state) : super(MockTemplateRepository()) {
    // Important: Override _loadCount method to avoid triggering
    // delay timer in tests
    _loadCount = () async {
      // Return state directly without delay
      return;
    };
    // Call immediately to ensure initialization is complete
    _loadCount();
  }

  final TemplateState _state;
  late Future<void> Function() _loadCount;
  bool incrementCalled = false;
  bool decrementCalled = false;

  @override
  TemplateState get state => _state;

  @override
  Future<void> increment() async {
    incrementCalled = true;

    return;
  }

  @override
  Future<void> decrement() async {
    decrementCalled = true;

    return;
  }
}
