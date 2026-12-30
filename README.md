# unique_mobile_id

A Flutter plugin that returns a **stable device identifier that survives app reinstalls** on iOS and, on nearly all devices, on Android. Modern, dependency-free, and Swift Package Manager (SPM) ready.

This package is a modernised fork of [alfanthariq/mobile_device_identifier](https://github.com/alfanthariq/mobile_device_identifier) — kept under the original BSD 3-Clause license. Changes vs. upstream are summarised in the [CHANGELOG](CHANGELOG.md).

## What's different

- **Swift Package Manager support** — works with Flutter's SPM-only iOS migration; no more "plugin does not support SPM" warning.
- **No third-party iOS dependencies** — uses Apple's native `Security.framework` Keychain APIs directly (drops the `JNKeychain` CocoaPods dependency).
- **Crash-safe** — no force-unwraps; `identifierForVendor` nil safely falls back to a random UUID.
- **Multi-fallback on Android** — Widevine DRM → `Settings.Secure.ANDROID_ID` → a stored random UUID.
- **Modern toolchain** — AGP 8.9, Kotlin 2.1, Java 11, `compileSdk` 36, `minSdk` 24, iOS 12+.

## Platforms

| Platform | Minimum | Identifier source                                        | Survives reinstall?           |
| -------- | ------- | -------------------------------------------------------- | ----------------------------- |
| iOS      | 12.0    | `identifierForVendor` cached in Keychain                 | Yes                           |
| Android  | 24      | Widevine `PROPERTY_DEVICE_UNIQUE_ID` (+ fallbacks)       | Yes, except the last fallback |

## Install

```yaml
dependencies:
  unique_mobile_id: ^0.1.1
```

## Usage

```dart
import 'package:unique_mobile_id/unique_mobile_id.dart';

final id = await UniqueMobileId().getDeviceId();
```

`getDeviceId()` returns `Future<String?>`. It is `null` on iOS between a restart of the device and its first unlock, because the Keychain is locked then. This only matters if your app runs in the background. Try again later and do not replace the ID you already know.

See the [example](example) for a complete app.

You can combine the value with any encoding scheme — e.g. Base64 — to produce a friendlier string:

```dart
final raw = await UniqueMobileId().getDeviceId();
final encoded = raw == null ? null : base64.encode(utf8.encode(raw));
// e.g. RjFGMUJDNUItQkJERC00NjZCLUE2MzgtQzRDNUZGMDdCQzhF
```

## How it works

### iOS

1. Reads from the Keychain (`kSecClassGenericPassword`, account `unique_mobile_id.device_id`, service = app bundle identifier).
2. If absent, generates one from `UIDevice.current.identifierForVendor?.uuidString` (or a fresh `UUID()` if nil).
3. Writes it back to the Keychain with `kSecAttrAccessibleAfterFirstUnlock`.

iOS keeps Keychain items when an app is uninstalled, so the identifier survives a reinstall. Apple does not document this as guaranteed behaviour.

### Android

1. Tries Widevine DRM's `PROPERTY_DEVICE_UNIQUE_ID` (uppercase hex with `:` separators).
2. Falls back to `Settings.Secure.ANDROID_ID` (skips the known buggy `9774d56d682e549c`).
3. Falls back to a random `UUID`, which is stored in the app's no-backup directory.

Widevine survives uninstall on devices that support it. `ANDROID_ID` survives uninstall but resets on factory reset, and since Android 8 it differs per signing key. The `UUID` fallback stays the same until the app is uninstalled.

## Privacy

A persistent device identifier can count as personal data. Check the App Store and Google Play policies, and disclose its use where they require it.

## Credits

Originally created by [Nafi' Alfanthariq](https://github.com/alfanthariq) as `mobile_device_identifier`. This package keeps the public API and BSD 3-Clause license; only the implementation, build system, and platform plumbing were modernised.

## License

BSD 3-Clause. See [LICENSE](LICENSE).
