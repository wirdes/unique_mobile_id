import 'unique_mobile_id_platform_interface.dart';

/// Returns a stable device identifier that survives app reinstalls.
///
/// On iOS the identifier is generated from `identifierForVendor` and persisted
/// in the system Keychain. On Android it is derived from the Widevine DRM
/// device unique ID, falling back to `Settings.Secure.ANDROID_ID` and finally a
/// random UUID if neither is available.
class UniqueMobileId {
  /// Returns the device identifier, or `null` if the platform did not respond.
  Future<String?> getDeviceId() {
    return UniqueMobileIdPlatform.instance.getDeviceId();
  }
}
