import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OneSignal.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            var segments: OneSignal.API.Apps.Segments { get }
            var outcomes: OneSignal.API.Apps.Outcomes { get }
            var emailAnalytics: OneSignal.API.Apps.EmailAnalytics { get }
            var activities: OneSignal.API.Apps.Activities { get }
            var liveActivities: OneSignal.API.Apps.LiveActivities { get }
            var users: OneSignal.API.Apps.Users { get }
            var subscriptions: OneSignal.API.Apps.Subscriptions { get }
            var subscriptionsByToken: OneSignal.API.Apps.SubscriptionsByToken { get }
            var notifications: OneSignal.API.Apps.Notifications { get }
            var auth: OneSignal.API.Apps.Auth { get }
            var journeys: OneSignal.API.Apps.Journeys { get }
            var inAppMessages: OneSignal.API.Apps.InAppMessages { get }
            func list() async throws(OneSignal.Failure) -> [OneSignal.App]
            func create(_ request: OneSignal.API.Apps.Request.Create) async throws(OneSignal.Failure) -> OneSignal.App
            func get(appId: String) async throws(OneSignal.Failure) -> OneSignal.App
            func replace(appId: String, _ request: OneSignal.API.Apps.Request.Replace) async throws(OneSignal.Failure) -> OneSignal.App
            func customEvents(appId: String, _ request: OneSignal.API.Apps.Request.CustomEvents) async throws(OneSignal.Failure) -> JSON
        }
    }
}

extension OneSignal.API.Apps: HTTP.Interface {}

extension OneSignal.API.Apps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apps"
    }
}

extension OneSignal.API.Apps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apps"
        HTTP.Body.json(OneSignal.API.Apps.Request.Create.self)
    }
}

extension OneSignal.API.Apps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apps"
        \.appId
    }
}

extension OneSignal.API.Apps.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apps"
        \.appId
        HTTP.Body.json(OneSignal.API.Apps.Request.Replace.self)
    }
}

extension OneSignal.API.Apps.CustomEvents: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apps"
        \.appId
        "custom_events"
        HTTP.Body.json(OneSignal.API.Apps.Request.CustomEvents.self)
    }
}

extension OneSignal.API.Apps {
    public enum Request {}
}

extension OneSignal.API.Apps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var players: Int64?
        public var messageablePlayers: Int64?
        public var updatedAt: String?
        public var createdAt: String?
        public var androidGcmSenderId: String?
        public var gcmKey: String?
        public var chromeWebOrigin: String?
        public var chromeKey: String?
        public var chromeWebDefaultNotificationIcon: String?
        public var chromeWebSubDomain: String?
        public var apnsEnv: OneSignal.API.Apps.Request.Create.ApnsEnv?
        public var apnsP12: String?
        public var apnsP12Password: String?
        public var apnsCertificates: String?
        public var safariApnsCertificates: String?
        public var safariApnsP12: String?
        public var safariApnsP12Password: String?
        public var apnsKeyId: String?
        public var apnsTeamId: String?
        public var apnsBundleId: String?
        public var apnsP8: String?
        public var safariSiteOrigin: String?
        public var safariPushId: String?
        @Named("safari_icon_16_16")
        public var safariIcon1616: String?
        @Named("safari_icon_32_32")
        public var safariIcon3232: String?
        @Named("safari_icon_64_64")
        public var safariIcon6464: String?
        @Named("safari_icon_128_128")
        public var safariIcon128128: String?
        @Named("safari_icon_256_256")
        public var safariIcon256256: String?
        public var siteName: String?
        public var basicAuthKey: String?
        public var organizationId: String?
        public var additionalDataIsRootPayload: Bool?

        public init(
            id: String? = nil,
            name: String? = nil,
            players: Int64? = nil,
            messageablePlayers: Int64? = nil,
            updatedAt: String? = nil,
            createdAt: String? = nil,
            androidGcmSenderId: String? = nil,
            gcmKey: String? = nil,
            chromeWebOrigin: String? = nil,
            chromeKey: String? = nil,
            chromeWebDefaultNotificationIcon: String? = nil,
            chromeWebSubDomain: String? = nil,
            apnsEnv: OneSignal.API.Apps.Request.Create.ApnsEnv? = nil,
            apnsP12: String? = nil,
            apnsP12Password: String? = nil,
            apnsCertificates: String? = nil,
            safariApnsCertificates: String? = nil,
            safariApnsP12: String? = nil,
            safariApnsP12Password: String? = nil,
            apnsKeyId: String? = nil,
            apnsTeamId: String? = nil,
            apnsBundleId: String? = nil,
            apnsP8: String? = nil,
            safariSiteOrigin: String? = nil,
            safariPushId: String? = nil,
            safariIcon1616: String? = nil,
            safariIcon3232: String? = nil,
            safariIcon6464: String? = nil,
            safariIcon128128: String? = nil,
            safariIcon256256: String? = nil,
            siteName: String? = nil,
            basicAuthKey: String? = nil,
            organizationId: String? = nil,
            additionalDataIsRootPayload: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.players = players
            self.messageablePlayers = messageablePlayers
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.androidGcmSenderId = androidGcmSenderId
            self.gcmKey = gcmKey
            self.chromeWebOrigin = chromeWebOrigin
            self.chromeKey = chromeKey
            self.chromeWebDefaultNotificationIcon = chromeWebDefaultNotificationIcon
            self.chromeWebSubDomain = chromeWebSubDomain
            self.apnsEnv = apnsEnv
            self.apnsP12 = apnsP12
            self.apnsP12Password = apnsP12Password
            self.apnsCertificates = apnsCertificates
            self.safariApnsCertificates = safariApnsCertificates
            self.safariApnsP12 = safariApnsP12
            self.safariApnsP12Password = safariApnsP12Password
            self.apnsKeyId = apnsKeyId
            self.apnsTeamId = apnsTeamId
            self.apnsBundleId = apnsBundleId
            self.apnsP8 = apnsP8
            self.safariSiteOrigin = safariSiteOrigin
            self.safariPushId = safariPushId
            self.safariIcon1616 = safariIcon1616
            self.safariIcon3232 = safariIcon3232
            self.safariIcon6464 = safariIcon6464
            self.safariIcon128128 = safariIcon128128
            self.safariIcon256256 = safariIcon256256
            self.siteName = siteName
            self.basicAuthKey = basicAuthKey
            self.organizationId = organizationId
            self.additionalDataIsRootPayload = additionalDataIsRootPayload
        }
    }
}

extension OneSignal.API.Apps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var players: Int64?
        public var messageablePlayers: Int64?
        public var updatedAt: String?
        public var createdAt: String?
        public var androidGcmSenderId: String?
        public var gcmKey: String?
        public var chromeWebOrigin: String?
        public var chromeKey: String?
        public var chromeWebDefaultNotificationIcon: String?
        public var chromeWebSubDomain: String?
        public var apnsEnv: OneSignal.API.Apps.Request.Replace.ApnsEnv?
        public var apnsP12: String?
        public var apnsP12Password: String?
        public var apnsCertificates: String?
        public var safariApnsCertificates: String?
        public var safariApnsP12: String?
        public var safariApnsP12Password: String?
        public var apnsKeyId: String?
        public var apnsTeamId: String?
        public var apnsBundleId: String?
        public var apnsP8: String?
        public var safariSiteOrigin: String?
        public var safariPushId: String?
        @Named("safari_icon_16_16")
        public var safariIcon1616: String?
        @Named("safari_icon_32_32")
        public var safariIcon3232: String?
        @Named("safari_icon_64_64")
        public var safariIcon6464: String?
        @Named("safari_icon_128_128")
        public var safariIcon128128: String?
        @Named("safari_icon_256_256")
        public var safariIcon256256: String?
        public var siteName: String?
        public var basicAuthKey: String?
        public var organizationId: String?
        public var additionalDataIsRootPayload: Bool?

        public init(
            id: String? = nil,
            name: String? = nil,
            players: Int64? = nil,
            messageablePlayers: Int64? = nil,
            updatedAt: String? = nil,
            createdAt: String? = nil,
            androidGcmSenderId: String? = nil,
            gcmKey: String? = nil,
            chromeWebOrigin: String? = nil,
            chromeKey: String? = nil,
            chromeWebDefaultNotificationIcon: String? = nil,
            chromeWebSubDomain: String? = nil,
            apnsEnv: OneSignal.API.Apps.Request.Replace.ApnsEnv? = nil,
            apnsP12: String? = nil,
            apnsP12Password: String? = nil,
            apnsCertificates: String? = nil,
            safariApnsCertificates: String? = nil,
            safariApnsP12: String? = nil,
            safariApnsP12Password: String? = nil,
            apnsKeyId: String? = nil,
            apnsTeamId: String? = nil,
            apnsBundleId: String? = nil,
            apnsP8: String? = nil,
            safariSiteOrigin: String? = nil,
            safariPushId: String? = nil,
            safariIcon1616: String? = nil,
            safariIcon3232: String? = nil,
            safariIcon6464: String? = nil,
            safariIcon128128: String? = nil,
            safariIcon256256: String? = nil,
            siteName: String? = nil,
            basicAuthKey: String? = nil,
            organizationId: String? = nil,
            additionalDataIsRootPayload: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.players = players
            self.messageablePlayers = messageablePlayers
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.androidGcmSenderId = androidGcmSenderId
            self.gcmKey = gcmKey
            self.chromeWebOrigin = chromeWebOrigin
            self.chromeKey = chromeKey
            self.chromeWebDefaultNotificationIcon = chromeWebDefaultNotificationIcon
            self.chromeWebSubDomain = chromeWebSubDomain
            self.apnsEnv = apnsEnv
            self.apnsP12 = apnsP12
            self.apnsP12Password = apnsP12Password
            self.apnsCertificates = apnsCertificates
            self.safariApnsCertificates = safariApnsCertificates
            self.safariApnsP12 = safariApnsP12
            self.safariApnsP12Password = safariApnsP12Password
            self.apnsKeyId = apnsKeyId
            self.apnsTeamId = apnsTeamId
            self.apnsBundleId = apnsBundleId
            self.apnsP8 = apnsP8
            self.safariSiteOrigin = safariSiteOrigin
            self.safariPushId = safariPushId
            self.safariIcon1616 = safariIcon1616
            self.safariIcon3232 = safariIcon3232
            self.safariIcon6464 = safariIcon6464
            self.safariIcon128128 = safariIcon128128
            self.safariIcon256256 = safariIcon256256
            self.siteName = siteName
            self.basicAuthKey = basicAuthKey
            self.organizationId = organizationId
            self.additionalDataIsRootPayload = additionalDataIsRootPayload
        }
    }
}

extension OneSignal.API.Apps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomEvents: Hashable, Sendable, JSON.Coded {
        public var events: [OneSignal.CustomEvent]

        public init(events: [OneSignal.CustomEvent]) {
            self.events = events
        }
    }
}

extension OneSignal.API.Apps.Request.Create {
    public enum ApnsEnv: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case sandbox
        case production
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "sandbox": .sandbox
                case "production": .production
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .sandbox: "sandbox"
            case .production: "production"
            case .other(let value): value
            }
        }
    }
}

extension OneSignal.API.Apps.Request.Replace {
    public enum ApnsEnv: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case sandbox
        case production
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "sandbox": .sandbox
                case "production": .production
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .sandbox: "sandbox"
            case .production: "production"
            case .other(let value): value
            }
        }
    }
}
