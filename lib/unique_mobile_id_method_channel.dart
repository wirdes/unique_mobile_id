/// Method channel implementation of the plugin.
library;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'unique_mobile_id_platform_interface.dart';

/// Implementation of [UniqueMobileIdPlatform] that uses a method channel.
class MethodChannelUniqueMobileId extends UniqueMobileIdPlatform {
  /// The channel used to talk to the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('unique_mobile_id');

  @override
  Future<String?> getDeviceId() async {
    return methodChannel.invokeMethod<String?>('getDeviceId');
  }
}
