## 0.1.0

Initial release as `unique_mobile_id`. Forked from
[alfanthariq/mobile_device_identifier](https://github.com/alfanthariq/mobile_device_identifier)
0.0.3 with the following changes:

- Add Swift Package Manager support (`ios/unique_mobile_id/Package.swift`).
- Replace the `JNKeychain` CocoaPods dependency with native
  `Security.framework` Keychain APIs.
- Rename Swift plugin class to `UniqueMobileIdPlugin`; remove force-unwrap on
  `identifierForVendor` (fall back to `UUID()`).
- Bump iOS deployment target from 11.0 to 12.0.
- Add Android fallback chain: Widevine → `Settings.Secure.ANDROID_ID` →
  random UUID.
- Always close the `MediaDrm` instance after reading the Widevine ID.
- Rename Android package to `com.wirdes.unique_mobile_id` and plugin class to
  `UniqueMobileIdPlugin`.
- Update Dart API to `UniqueMobileId().getDeviceId()`.
- Modernise tests (use `TestDefaultBinaryMessengerBinding`).
