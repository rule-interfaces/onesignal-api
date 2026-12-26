public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyListItem: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var appId: String?
        public var name: String?
        public var state: OneSignal.JourneyListItem.State?
        public var createdAt: String?
        public var updatedAt: String?
        public var startedAt: String?
        public var archivedAt: String?
        public var createdSource: String?
        public var schedule: OneSignal.JourneySchedule?
        public var audience: OneSignal.JourneyListAudience?
        public var reentryRules: OneSignal.JourneyReentryRules?

        public init(
            id: String? = nil,
            appId: String? = nil,
            name: String? = nil,
            state: OneSignal.JourneyListItem.State? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            startedAt: String? = nil,
            archivedAt: String? = nil,
            createdSource: String? = nil,
            schedule: OneSignal.JourneySchedule? = nil,
            audience: OneSignal.JourneyListAudience? = nil,
            reentryRules: OneSignal.JourneyReentryRules? = nil
        ) {
            self.id = id
            self.appId = appId
            self.name = name
            self.state = state
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.startedAt = startedAt
            self.archivedAt = archivedAt
            self.createdSource = createdSource
            self.schedule = schedule
            self.audience = audience
            self.reentryRules = reentryRules
        }
    }
}

extension OneSignal.JourneyListItem.State {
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

extension OneSignal.JourneyListItem {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case scheduled
        case processing
        case active
        case archived
        case other(String)
    }
}
