import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'unique_mobile_id_platform_interface.dart';

class MethodChannelUniqueMobileId extends UniqueMobileIdPlatform {
  @visibleForTesting
  final methodChannel = const MethodChannel('unique_mobile_id');

  @override
  Future<String?> getDeviceId() async {
    return methodChannel.invokeMethod<String?>('getDeviceId');
  }
}
