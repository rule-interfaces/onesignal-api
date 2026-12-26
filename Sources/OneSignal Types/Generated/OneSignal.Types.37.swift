public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Journey: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var appId: String?
        public var name: String?
        public var description: String?
        public var state: OneSignal.Journey.State?
        public var createdAt: String?
        public var updatedAt: String?
        public var startedAt: String?
        public var archivedAt: String?
        public var createdSource: String?
        public var audience: OneSignal.JourneyAudience?
        public var earlyExit: OneSignal.JourneyEarlyExit?
        public var reentryRules: OneSignal.JourneyReentryRules?
        public var schedule: OneSignal.JourneySchedule?
        public var nodes: [OneSignal.JourneyNode]?
        public var concurrencyKey: String?

        public init(
            id: String? = nil,
            appId: String? = nil,
            name: String? = nil,
            description: String? = nil,
            state: OneSignal.Journey.State? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            startedAt: String? = nil,
            archivedAt: String? = nil,
            createdSource: String? = nil,
            audience: OneSignal.JourneyAudience? = nil,
            earlyExit: OneSignal.JourneyEarlyExit? = nil,
            reentryRules: OneSignal.JourneyReentryRules? = nil,
            schedule: OneSignal.JourneySchedule? = nil,
            nodes: [OneSignal.JourneyNode]? = nil,
            concurrencyKey: String? = nil
        ) {
            self.id = id
            self.appId = appId
            self.name = name
            self.description = description
            self.state = state
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.startedAt = startedAt
            self.archivedAt = archivedAt
            self.createdSource = createdSource
            self.audience = audience
            self.earlyExit = earlyExit
            self.reentryRules = reentryRules
            self.schedule = schedule
            self.nodes = nodes
            self.concurrencyKey = concurrencyKey
        }
    }
}

extension OneSignal.Journey.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "scheduled": .scheduled
            case "processing": .processing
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
        case .processing: "processing"
        case .active: "active"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension OneSignal.Journey {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case scheduled
        case processing
        case active
        case archived
        case other(String)
    }
}
