public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OneSignal_Types

extension OneSignalContracts.API.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Journeys: Journeys.Interface, Sendable {
        public protocol Interface {
            var stats: OneSignalContracts.API.Apps.Journeys.Stats { get }
            var nodes: OneSignalContracts.API.Apps.Journeys.Nodes { get }
            func get(appId: String, _ query: OneSignalContracts.API.Apps.Journeys.Request.GetAppIdQuery) async throws(OneSignal.Failure) -> OneSignal.JourneyListResponse
            func create(appId: String, _ request: OneSignalContracts.API.Apps.Journeys.Request.Create) async throws(OneSignal.Failure) -> OneSignal.Journey
            func get(appId: String, journeyId: String) async throws(OneSignal.Failure) -> OneSignal.Journey
            func update(appId: String, journeyId: String, _ request: OneSignalContracts.API.Apps.Journeys.Request.Update) async throws(OneSignal.Failure) -> OneSignal.Journey
            func delete(appId: String, journeyId: String) async throws(OneSignal.Failure) -> OneSignal.GenericSuccessBoolResponse
            func duplicate(appId: String, journeyId: String, _ request: OneSignalContracts.API.Apps.Journeys.Request.Duplicate) async throws(OneSignal.Failure) -> OneSignal.Journey
        }
    }
}

extension OneSignalContracts.API.Apps.Journeys: HTTP.Interface {}

extension OneSignalContracts.API.Apps.Journeys.GetAppIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apps"
        \.appId
        "journeys"
        HTTP.Query.form(OneSignalContracts.API.Apps.Journeys.Request.GetAppIdQuery.self)
    }
}

extension OneSignalContracts.API.Apps.Journeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apps"
        \.appId
        "journeys"
        HTTP.Body.json(OneSignalContracts.API.Apps.Journeys.Request.Create.self)
    }
}

extension OneSignalContracts.API.Apps.Journeys.GetAppIdJourneyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apps"
        \.appId
        "journeys"
        \.journeyId
    }
}

extension OneSignalContracts.API.Apps.Journeys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apps"
        \.appId
        "journeys"
        \.journeyId
        HTTP.Body.json(OneSignalContracts.API.Apps.Journeys.Request.Update.self)
    }
}

extension OneSignalContracts.API.Apps.Journeys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apps"
        \.appId
        "journeys"
        \.journeyId
    }
}

extension OneSignalContracts.API.Apps.Journeys.Duplicate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apps"
        \.appId
        "journeys"
        \.journeyId
        "duplicate"
        HTTP.Body.json(OneSignalContracts.API.Apps.Journeys.Request.Duplicate.self)
    }
}

extension OneSignalContracts.API.Apps.Journeys {
    public enum Request {}
}

extension OneSignalContracts.API.Apps.Journeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAppIdQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var limit: Int64?

        public init(cursor: String? = nil, limit: Int64? = nil) {
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension OneSignalContracts.API.Apps.Journeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var audience: OneSignal.JourneyAudience?
        public var earlyExit: OneSignal.JourneyEarlyExit?
        public var reentryRules: OneSignal.JourneyReentryRules?
        public var schedule: OneSignal.JourneySchedule?
        public var nodes: [OneSignal.JourneyNode]?

        public init(
            name: String,
            description: String? = nil,
            audience: OneSignal.JourneyAudience? = nil,
            earlyExit: OneSignal.JourneyEarlyExit? = nil,
            reentryRules: OneSignal.JourneyReentryRules? = nil,
            schedule: OneSignal.JourneySchedule? = nil,
            nodes: [OneSignal.JourneyNode]? = nil
        ) {
            self.name = name
            self.description = description
            self.audience = audience
            self.earlyExit = earlyExit
            self.reentryRules = reentryRules
            self.schedule = schedule
            self.nodes = nodes
        }
    }
}

extension OneSignalContracts.API.Apps.Journeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var audience: OneSignal.JourneyAudience?
        public var earlyExit: OneSignal.JourneyEarlyExit?
        public var reentryRules: OneSignal.JourneyReentryRules?
        public var schedule: OneSignal.JourneySchedule?
        public var nodes: [OneSignal.JourneyNode]?
        public var state: OneSignalContracts.API.Apps.Journeys.Request.Update.State?
        public var concurrencyKey: String?

        public init(
            name: String? = nil,
            description: String? = nil,
            audience: OneSignal.JourneyAudience? = nil,
            earlyExit: OneSignal.JourneyEarlyExit? = nil,
            reentryRules: OneSignal.JourneyReentryRules? = nil,
            schedule: OneSignal.JourneySchedule? = nil,
            nodes: [OneSignal.JourneyNode]? = nil,
            state: OneSignalContracts.API.Apps.Journeys.Request.Update.State? = nil,
            concurrencyKey: String? = nil
        ) {
            self.name = name
            self.description = description
            self.audience = audience
            self.earlyExit = earlyExit
            self.reentryRules = reentryRules
            self.schedule = schedule
            self.nodes = nodes
            self.state = state
            self.concurrencyKey = concurrencyKey
        }
    }
}

extension OneSignalContracts.API.Apps.Journeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Duplicate: Hashable, Sendable, JSON.Coded {
        public var overrides: OneSignal.DuplicateJourneyOverrides?

        public init(overrides: OneSignal.DuplicateJourneyOverrides? = nil) {
            self.overrides = overrides
        }
    }
}

extension OneSignalContracts.API.Apps.Journeys.Request.Update.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "scheduled": .scheduled
            case "active": .active
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .scheduled: "scheduled"
        case .active: "active"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension OneSignalContracts.API.Apps.Journeys.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case scheduled
        case active
        case archived
        case other(String)
    }
}
