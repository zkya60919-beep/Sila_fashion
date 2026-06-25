import 'package:flutter_test/flutter_test.dart';
import 'package:sila_fashion/main.dart';

void main() {
  testWidgets('App should render', (WidgetTester tester) async {
    await tester.pumpWidget(const SilaFashionApp());
    expect(find.byType(SilaFashionApp), findsOneWidget);
  });
}
