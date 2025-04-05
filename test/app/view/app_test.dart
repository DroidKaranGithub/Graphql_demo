import 'package:flutter_avatar_connex/app/app.dart';
import 'package:flutter_avatar_connex/features/template/template_page.dart';
import 'package:flutter_avatar_connex/features/template/template_state.dart';
import 'package:flutter_avatar_connex/features/template/template_viewmodel.dart';
import 'package:flutter_avatar_connex/repositories/template/template_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockTemplateRepository extends Mock implements TemplateRepository {}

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

void main() {
  group('App', () {
    testWidgets('renders CounterPage', (tester) async {
      final loadedState = TemplateState(isLoading: false, count: 42);
      
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            templateViewModelProvider.overrideWith(
              (ref) => FakeTemplateViewModel(loadedState),
            ),
          ],
          child: const App(),
        ),
      );
      
      await tester.pumpAndSettle();
      
      expect(find.byType(TemplatePage), findsOneWidget);
    });
  });
}
