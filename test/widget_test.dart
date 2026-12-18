import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_sau_welcome_app/main.dart';

void main() {
  testWidgets('App builds smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const FlutterSauWelcomeApp());
    expect(find.text('Login'), findsOneWidget);
  });
}