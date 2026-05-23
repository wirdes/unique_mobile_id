import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'unique_mobile_id_method_channel.dart';

abstract class UniqueMobileIdPlatform extends PlatformInterface {
  UniqueMobileIdPlatform() : super(token: _token);

  static final Object _token = Object();

  static UniqueMobileIdPlatform _instance = MethodChannelUniqueMobileId();

  static UniqueMobileIdPlatform get instance => _instance;

  static set instance(UniqueMobileIdPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getDeviceId();
}
