/// Interface that platform implementations of the plugin extend.
library;

import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'unique_mobile_id_method_channel.dart';

/// Base class of the platform implementations.
abstract class UniqueMobileIdPlatform extends PlatformInterface {
  /// Creates a platform implementation.
  UniqueMobileIdPlatform() : super(token: _token);

  static final Object _token = Object();

  static UniqueMobileIdPlatform _instance = MethodChannelUniqueMobileId();

  /// The implementation in use, [MethodChannelUniqueMobileId] by default.
  static UniqueMobileIdPlatform get instance => _instance;

  static set instance(UniqueMobileIdPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// Returns the device identifier, or `null` if it is not available yet.
  Future<String?> getDeviceId();
}
