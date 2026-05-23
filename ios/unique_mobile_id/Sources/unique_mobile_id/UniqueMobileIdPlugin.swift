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

    private func getOrCreateDeviceId() -> String {
        if let existing = readFromKeychain() {
            return existing
        }
        let new = UIDevice.current.identifierForVendor?.uuidString ?? UUID().uuidString
        writeToKeychain(new)
        return new
    }

    private var service: String {
        Bundle.main.bundleIdentifier ?? Self.channelName
    }

    private func readFromKeychain() -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: Self.keychainAccount,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne,
        ]
        var item: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &item)
        guard status == errSecSuccess,
              let data = item as? Data,
              let value = String(data: data, encoding: .utf8) else {
            return nil
        }
        return value
    }

    private func writeToKeychain(_ value: String) {
        guard let data = value.data(using: .utf8) else { return }
        let baseQuery: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: Self.keychainAccount,
        ]
        SecItemDelete(baseQuery as CFDictionary)
        var addQuery = baseQuery
        addQuery[kSecValueData as String] = data
        addQuery[kSecAttrAccessible as String] = kSecAttrAccessibleAfterFirstUnlock
        SecItemAdd(addQuery as CFDictionary, nil)
    }
}
