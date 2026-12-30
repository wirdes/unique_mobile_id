import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:unique_mobile_id/unique_mobile_id.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('returns the same identifier every time', (tester) async {
    final first = await UniqueMobileId().getDeviceId();
    final second = await UniqueMobileId().getDeviceId();
    expect(first, isNotEmpty);
    expect(second, first);
  });
}
