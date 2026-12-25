public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OneSignal.API.Notifications {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CountUnsaved: CountUnsaved.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OneSignal.API.Notifications.CountUnsaved.Request.Create) async throws(OneSignal.Failure) -> OneSignal.EstimateNotificationRecipientsSuccessResponse
        }
    }
}

extension OneSignal.API.Notifications.CountUnsaved: HTTP.Interface {}

extension OneSignal.API.Notifications.CountUnsaved.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "notifications/count-unsaved"
        HTTP.Body.json(OneSignal.API.Notifications.CountUnsaved.Request.Create.self)
    }
}

extension OneSignal.API.Notifications.CountUnsaved {
    public enum Request {}
}

extension OneSignal.API.Notifications.CountUnsaved.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var appId: String
        public var includedSegments: [String]?
        public var excludedSegments: [String]?
        public var filters: [OneSignal.FilterExpression]?
        public var includeAliases: [String: [String]]?
        public var targetChannel: OneSignal.API.Notifications.CountUnsaved.Request.Create.TargetChannel?

        public init(
            appId: String,
            includedSegments: [String]? = nil,
            excludedSegments: [String]? = nil,
            filters: [OneSignal.FilterExpression]? = nil,
            includeAliases: [String: [String]]? = nil,
            targetChannel: OneSignal.API.Notifications.CountUnsaved.Request.Create.TargetChannel? = nil
        ) {
            self.appId = appId
            self.includedSegments = includedSegments
            self.excludedSegments = excludedSegments
            self.filters = filters
            self.includeAliases = includeAliases
            self.targetChannel = targetChannel
        }
    }
}

extension OneSignal.API.Notifications.CountUnsaved.Request.Create {
    public enum TargetChannel: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case push
        case email
        case sms
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "push": .push
                case "email": .email
                case "sms": .sms
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .push: "push"
            case .email: "email"
            case .sms: "sms"
            case .other(let value): value
            }
        }
    }
}
