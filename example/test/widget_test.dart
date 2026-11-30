import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_smart_image_example/main.dart';

void main() {
  testWidgets('demo app loads', (tester) async {
    await tester.pumpWidget(const DemoApp());
    expect(find.text('SmartImage'), findsOneWidget);
  });
}
