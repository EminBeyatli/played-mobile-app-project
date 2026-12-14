import 'package:flutter_test/flutter_test.dart';
import 'package:played/main.dart';

void main() {
  testWidgets('Played app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const PlayedApp());
    expect(find.text('played'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 2100));
  });
}