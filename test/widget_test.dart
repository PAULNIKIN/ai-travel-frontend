import 'package:flutter_test/flutter_test.dart';
import 'package:ai_travel_partner/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const AiTravelApp());
    expect(find.byType(AiTravelApp), findsOneWidget);
  });
}
