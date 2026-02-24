import 'package:flutter_test/flutter_test.dart';
import 'package:billiardcues/main.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const BilliardCuesApp());
    expect(find.byType(BilliardCuesApp), findsOneWidget);
  });
}
