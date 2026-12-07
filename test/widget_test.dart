import 'package:flutter_test/flutter_test.dart';
import 'package:arcana_lite/main.dart';

void main() {
  testWidgets('Arcana Lite app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const ArcanaLiteApp());

    expect(find.text('ARCANA LITE'), findsOneWidget);
  });
}
