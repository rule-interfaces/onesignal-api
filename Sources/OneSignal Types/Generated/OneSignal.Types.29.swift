public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscription: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: OneSignal.Subscription.TypeValue?
        public var token: String?
        public var enabled: Bool?
        public var notificationTypes: Int64?
        public var sessionTime: Int64?
        public var sessionCount: Int64?
        public var sdk: String?
        public var deviceModel: String?
        public var deviceOs: String?
        public var rooted: Bool?
        public var testType: Int64?
        public var appVersion: String?
        public var netType: Int64?
        public var carrier: String?
        public var webAuth: String?
        public var webP256: String?

        public init(
            id: String? = nil,
            type: OneSignal.Subscription.TypeValue? = nil,
            token: String? = nil,
            enabled: Bool? = nil,
            notificationTypes: Int64? = nil,
            sessionTime: Int64? = nil,
            sessionCount: Int64? = nil,
            sdk: String? = nil,
            deviceModel: String? = nil,
            deviceOs: String? = nil,
            rooted: Bool? = nil,
            testType: Int64? = nil,
            appVersion: String? = nil,
            netType: Int64? = nil,
            carrier: String? = nil,
            webAuth: String? = nil,
            webP256: String? = nil
        ) {
            self.id = id
            self.type = type
            self.token = token
            self.enabled = enabled
            self.notificationTypes = notificationTypes
            self.sessionTime = sessionTime
            self.sessionCount = sessionCount
            self.sdk = sdk
            self.deviceModel = deviceModel
            self.deviceOs = deviceOs
            self.rooted = rooted
            self.testType = testType
            self.appVersion = appVersion
            self.netType = netType
            self.carrier = carrier
            self.webAuth = webAuth
            self.webP256 = webP256
        }
    }
}

extension OneSignal.Subscription.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "iOSPush": .iOsPush
            case "AndroidPush": .androidPush
            case "FireOSPush": .fireOsPush
            case "ChromeExtensionPush": .chromeExtensionPush
            case "ChromePush": .chromePush
            case "WindowsPush": .windowsPush
            case "SafariLegacyPush": .safariLegacyPush
            case "FirefoxPush": .firefoxPush
            case "macOSPush": .macOsPush
            case "HuaweiPush": .huaweiPush
            case "SafariPush": .safariPush
            case "Email": .email
            case "SMS": .sms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .iOsPush: "iOSPush"
        case .androidPush: "AndroidPush"
        case .fireOsPush: "FireOSPush"
        case .chromeExtensionPush: "ChromeExtensionPush"
        case .chromePush: "ChromePush"
        case .windowsPush: "WindowsPush"
        case .safariLegacyPush: "SafariLegacyPush"
        case .firefoxPush: "FirefoxPush"
        case .macOsPush: "macOSPush"
        case .huaweiPush: "HuaweiPush"
        case .safariPush: "SafariPush"
        case .email: "Email"
        case .sms: "SMS"
        case .other(let value): value
        }
    }
}

extension OneSignal.Subscription {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case iOsPush
        case androidPush
        case fireOsPush
        case chromeExtensionPush
        case chromePush
        case windowsPush
        case safariLegacyPush
        case firefoxPush
        case macOsPush
        case huaweiPush
        case safariPush
        case email
        case sms
        case other(String)
    }
}
