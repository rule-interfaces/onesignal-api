public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OneSignal_Types

extension OneSignalContracts.API.Apps.Activities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activity: Activity.Interface, Sendable {
        public protocol Interface {
            func update(
                appId: String,
                activityType: String,
                _ request: OneSignalContracts.API.Apps.Activities.Activity.Request.Update
            ) async throws(OneSignal.Failure) -> OneSignal.StartLiveActivitySuccessResponse
        }
    }
}

extension OneSignalContracts.API.Apps.Activities.Activity: HTTP.Interface {}

extension OneSignalContracts.API.Apps.Activities.Activity.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apps"
        \.appId
        "activities/activity"
        \.activityType
        HTTP.Body.json(OneSignalContracts.API.Apps.Activities.Activity.Request.Update.self)
    }
}

extension OneSignalContracts.API.Apps.Activities.Activity {
    public enum Request {}
}

extension OneSignalContracts.API.Apps.Activities.Activity.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let event: OneSignalContracts.API.Apps.Activities.Activity.Request.Update.Event
        public var activityId: String
        public var eventAttributes: JSON
        public var eventUpdates: JSON
        public var contents: OneSignal.LanguageStringMap
        public var headings: OneSignal.LanguageStringMap
        public var staleDate: Int64?
        public var priority: Int64?
        public var iosRelevanceScore: Double?
        public var idempotencyKey: String?
        public var includeAliases: [String: [String]]?
        public var includeSubscriptionIds: [String]?
        public var includedSegments: [String]?
        public var excludedSegments: [String]?
        public var filters: [OneSignal.FilterExpression]?

        public init(
            name: String,
            activityId: String,
            eventAttributes: JSON,
            eventUpdates: JSON,
            contents: OneSignal.LanguageStringMap,
            headings: OneSignal.LanguageStringMap,
            staleDate: Int64? = nil,
            priority: Int64? = nil,
            iosRelevanceScore: Double? = nil,
            idempotencyKey: String? = nil,
            includeAliases: [String: [String]]? = nil,
            includeSubscriptionIds: [String]? = nil,
            includedSegments: [String]? = nil,
            excludedSegments: [String]? = nil,
            filters: [OneSignal.FilterExpression]? = nil
        ) {
            self.name = name
            self.activityId = activityId
            self.eventAttributes = eventAttributes
            self.eventUpdates = eventUpdates
            self.contents = contents
            self.headings = headings
            self.staleDate = staleDate
            self.priority = priority
            self.iosRelevanceScore = iosRelevanceScore
            self.idempotencyKey = idempotencyKey
            self.includeAliases = includeAliases
            self.includeSubscriptionIds = includeSubscriptionIds
            self.includedSegments = includedSegments
            self.excludedSegments = excludedSegments
            self.filters = filters
            self.event = .start
        }

        private init(
            name: String,
            event: OneSignalContracts.API.Apps.Activities.Activity.Request.Update.Event,
            activityId: String,
            eventAttributes: JSON,
            eventUpdates: JSON,
            contents: OneSignal.LanguageStringMap,
            headings: OneSignal.LanguageStringMap,
            staleDate: Int64?,
            priority: Int64?,
            iosRelevanceScore: Double?,
            idempotencyKey: String?,
            includeAliases: [String: [String]]?,
            includeSubscriptionIds: [String]?,
            includedSegments: [String]?,
            excludedSegments: [String]?,
            filters: [OneSignal.FilterExpression]?
        ) {
            self.name = name
            self.event = event
            self.activityId = activityId
            self.eventAttributes = eventAttributes
            self.eventUpdates = eventUpdates
            self.contents = contents
            self.headings = headings
            self.staleDate = staleDate
            self.priority = priority
            self.iosRelevanceScore = iosRelevanceScore
            self.idempotencyKey = idempotencyKey
            self.includeAliases = includeAliases
            self.includeSubscriptionIds = includeSubscriptionIds
            self.includedSegments = includedSegments
            self.excludedSegments = excludedSegments
            self.filters = filters
        }
    }
}

extension OneSignalContracts.API.Apps.Activities.Activity.Request.Update.Event {
    public var description: String { rawValue }
}

extension OneSignalContracts.API.Apps.Activities.Activity.Request.Update {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case start
    }
}
