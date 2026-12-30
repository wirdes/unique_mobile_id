import Flutter
import UIKit
import Security

public class UniqueMobileIdPlugin: NSObject, FlutterPlugin {
    private static let channelName = "unique_mobile_id"
    private static let keychainAccount = "unique_mobile_id.device_id"

    public static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(name: channelName, binaryMessenger: registrar.messenger())
        let instance = UniqueMobileIdPlugin()
        registrar.addMethodCallDelegate(instance, channel: channel)
    }

    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "getDeviceId":
            result(getOrCreateDeviceId())
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    /// Returns nil while the Keychain is locked, which is the case between a
    /// restart of the device and its first unlock. Creating an identifier then
    /// could return a different one than the identifier already stored.
    private func getOrCreateDeviceId() -> String? {
        let (stored, status) = readFromKeychain()
        if let stored = stored {
            return stored
        }
        if status == errSecInteractionNotAllowed {
            return nil
        }
        let vendorId = UIDevice.current.identifierForVendor?.uuidString
        guard status == errSecItemNotFound else {
            // The Keychain is not usable, so a random identifier would change
            // with every call.
            return vendorId
        }
        let new = vendorId ?? UUID().uuidString
        switch addToKeychain(new) {
        case errSecSuccess:
            return new
        case errSecDuplicateItem:
            // Stored by someone else in the meantime, e.g. an app extension.
            return readFromKeychain().value
        case errSecInteractionNotAllowed:
            return nil
        default:
            return vendorId
        }
    }

    private var service: String {
        Bundle.main.bundleIdentifier ?? Self.channelName
    }

    private func readFromKeychain() -> (value: String?, status: OSStatus) {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: Self.keychainAccount,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne,
        ]
        var item: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &item)
        guard status == errSecSuccess, let data = item as? Data else {
            return (nil, status)
        }
        return (String(data: data, encoding: .utf8), status)
    }

    private func addToKeychain(_ value: String) -> OSStatus {
        let attributes: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: Self.keychainAccount,
            kSecValueData as String: Data(value.utf8),
            kSecAttrAccessible as String: kSecAttrAccessibleAfterFirstUnlock,
        ]
        return SecItemAdd(attributes as CFDictionary, nil)
    }
}
