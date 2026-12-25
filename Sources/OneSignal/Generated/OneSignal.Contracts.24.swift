public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OneSignal.API.Apps.Journeys {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Nodes: Nodes.Interface, Sendable {
        public protocol Interface {
            func update(appId: String, journeyId: String, nodeId: String, _ request: OneSignal.API.Apps.Journeys.Nodes.Request.Update) async throws(OneSignal.Failure) -> OneSignal.Journey
        }
    }
}

extension OneSignal.API.Apps.Journeys.Nodes: HTTP.Interface {}

extension OneSignal.API.Apps.Journeys.Nodes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apps"
        \.appId
        "journeys"
        \.journeyId
        "nodes"
        \.nodeId
        HTTP.Body.json(OneSignal.API.Apps.Journeys.Nodes.Request.Update.self)
    }
}

extension OneSignal.API.Apps.Journeys.Nodes {
    public enum Request {}
}

extension OneSignal.API.Apps.Journeys.Nodes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var clientNodeId: String?
        public var annotation: String?
        public var durationSeconds: Int64?
        public var relativeTo: OneSignal.API.Apps.Journeys.Nodes.Request.Update.RelativeTo?
        public var windows: [OneSignal.JourneyTimeWindow]?
        public var timeZone: String?
        public var useUserTimeZone: Bool?
        public var templateId: String?
        public var iamId: String?
        public var userTtlSeconds: Int64?
        public var webhookId: String?
        public var assignments: [String: String]?
        public var randomizeOnEntry: Bool?
        public var branches: [OneSignal.JourneyBranch]?
        public var expiration: OneSignal.JourneyWaitUntilExpiration?
        public var concurrencyKey: String?

        public init(
            clientNodeId: String? = nil,
            annotation: String? = nil,
            durationSeconds: Int64? = nil,
            relativeTo: OneSignal.API.Apps.Journeys.Nodes.Request.Update.RelativeTo? = nil,
            windows: [OneSignal.JourneyTimeWindow]? = nil,
            timeZone: String? = nil,
            useUserTimeZone: Bool? = nil,
            templateId: String? = nil,
            iamId: String? = nil,
            userTtlSeconds: Int64? = nil,
            webhookId: String? = nil,
            assignments: [String: String]? = nil,
            randomizeOnEntry: Bool? = nil,
            branches: [OneSignal.JourneyBranch]? = nil,
            expiration: OneSignal.JourneyWaitUntilExpiration? = nil,
            concurrencyKey: String? = nil
        ) {
            self.clientNodeId = clientNodeId
            self.annotation = annotation
            self.durationSeconds = durationSeconds
            self.relativeTo = relativeTo
            self.windows = windows
            self.timeZone = timeZone
            self.useUserTimeZone = useUserTimeZone
            self.templateId = templateId
            self.iamId = iamId
            self.userTtlSeconds = userTtlSeconds
            self.webhookId = webhookId
            self.assignments = assignments
            self.randomizeOnEntry = randomizeOnEntry
            self.branches = branches
            self.expiration = expiration
            self.concurrencyKey = concurrencyKey
        }
    }
}

extension OneSignal.API.Apps.Journeys.Nodes.Request.Update {
    public enum RelativeTo: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case scheduleInTimezone
        case lastActiveTime
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "schedule_in_timezone": .scheduleInTimezone
                case "last_active_time": .lastActiveTime
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .scheduleInTimezone: "schedule_in_timezone"
            case .lastActiveTime: "last_active_time"
            case .other(let value): value
            }
        }
    }
}
