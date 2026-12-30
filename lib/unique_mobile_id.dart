/// Stable device identifiers for iOS and Android.
library;

import 'unique_mobile_id_platform_interface.dart';

/// Returns a stable device identifier that survives app reinstalls.
///
/// On iOS the identifier is generated from `identifierForVendor` and persisted
/// in the system Keychain. On Android it is derived from the Widevine DRM
/// device unique ID, falling back to `Settings.Secure.ANDROID_ID` and finally a
/// random UUID, stored until the app is uninstalled, if neither is available.
class UniqueMobileId {
  /// Returns the device identifier.
  ///
  /// The result is `null` on iOS while the Keychain is locked, between a restart
  /// of the device and its first unlock. Try again later in that case.
  Future<String?> getDeviceId() {
    return UniqueMobileIdPlatform.instance.getDeviceId();
  }
}
