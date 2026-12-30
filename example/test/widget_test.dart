import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:unique_mobile_id_example/main.dart';

void main() {
  testWidgets('shows the device identifier', (tester) async {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('unique_mobile_id'),
      (call) async => 'test-id',
    );
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(find.text('test-id'), findsOneWidget);
  });
}
