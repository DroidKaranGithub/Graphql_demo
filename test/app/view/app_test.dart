import 'package:flutter_avatar_connex/app/app.dart';
import 'package:flutter_avatar_connex/features/template/template_page.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('App', () {
    testWidgets('renders CounterPage', (tester) async {
      await tester.pumpWidget(const App());
      expect(find.byType(TemplatePage), findsOneWidget);
    });
  });
}
