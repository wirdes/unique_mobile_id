import 'package:flutter_test/flutter_test.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:unique_mobile_id/unique_mobile_id.dart';
import 'package:unique_mobile_id/unique_mobile_id_method_channel.dart';
import 'package:unique_mobile_id/unique_mobile_id_platform_interface.dart';

class _MockUniqueMobileIdPlatform
    with MockPlatformInterfaceMixin
    implements UniqueMobileIdPlatform {
  @override
  Future<String?> getDeviceId() => Future.value('42');
}

void main() {
  final initialPlatform = UniqueMobileIdPlatform.instance;

  test('$MethodChannelUniqueMobileId is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelUniqueMobileId>());
  });

  test('getDeviceId returns value from platform', () async {
    final plugin = UniqueMobileId();
    final fakePlatform = _MockUniqueMobileIdPlatform();
    UniqueMobileIdPlatform.instance = fakePlatform;

    expect(await plugin.getDeviceId(), '42');
  });
}
