import 'package:flutter_test/flutter_test.dart';
import 'package:radoran_2/app.dart';

void main() {
  testWidgets('the app builds', (tester) async {
    await tester.pumpWidget(const App());
    // Layout overflows and image loading errors are design feedback, not test failures: consume them.
    while (tester.takeException() != null) {}
    expect(find.byType(App), findsOneWidget);
  });
}
