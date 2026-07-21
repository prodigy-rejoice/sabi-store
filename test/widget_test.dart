import 'package:flutter_test/flutter_test.dart';
import 'package:monnify_hackathon/app/app.locator.dart';
import 'package:monnify_hackathon/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await setupLocator();
    await tester.pumpWidget(const MainApp());
    expect(find.byType(MainApp), findsOneWidget);
  });
}
