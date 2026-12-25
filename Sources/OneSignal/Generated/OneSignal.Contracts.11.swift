public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OneSignal.API.Apps {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LiveActivities: LiveActivities.Interface, Sendable {
        public protocol Interface {
            func notifications(
                appId: String,
                activityId: String,
                _ request: OneSignal.API.Apps.LiveActivities.Request.Notifications
            ) async throws(OneSignal.Failure) -> OneSignal.UpdateLiveActivitySuccessResponse
        }
    }
}

extension OneSignal.API.Apps.LiveActivities: HTTP.Interface {}

extension OneSignal.API.Apps.LiveActivities.Notifications: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apps"
        \.appId
        "live_activities"
        \.activityId
        "notifications"
        HTTP.Body.json(OneSignal.API.Apps.LiveActivities.Request.Notifications.self)
    }
}

extension OneSignal.API.Apps.LiveActivities {
    public enum Request {}
}

extension OneSignal.API.Apps.LiveActivities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notifications: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var event: OneSignal.API.Apps.LiveActivities.Request.Notifications.Event
        public var eventUpdates: JSON
        public var contents: OneSignal.LanguageStringMap?
        public var headings: OneSignal.LanguageStringMap?
        public var sound: String?
        public var iosSound: String?
        public var staleDate: Int64?
        public var dismissalDate: Int64?
        public var priority: Int64?
        public var iosRelevanceScore: Double?

        public init(
            name: String,
            event: OneSignal.API.Apps.LiveActivities.Request.Notifications.Event,
            eventUpdates: JSON,
            contents: OneSignal.LanguageStringMap? = nil,
            headings: OneSignal.LanguageStringMap? = nil,
            sound: String? = nil,
            iosSound: String? = nil,
            staleDate: Int64? = nil,
            dismissalDate: Int64? = nil,
            priority: Int64? = nil,
            iosRelevanceScore: Double? = nil
        ) {
            self.name = name
            self.event = event
            self.eventUpdates = eventUpdates
            self.contents = contents
            self.headings = headings
            self.sound = sound
            self.iosSound = iosSound
            self.staleDate = staleDate
            self.dismissalDate = dismissalDate
            self.priority = priority
            self.iosRelevanceScore = iosRelevanceScore
        }
    }
}

extension OneSignal.API.Apps.LiveActivities.Request.Notifications {
    public enum Event: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case update
        case end
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "update": .update
                case "end": .end
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .update: "update"
            case .end: "end"
            case .other(let value): value
            }
        }
    }
}
