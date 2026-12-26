public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InAppMessageDetail: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var appId: String?
        public var name: String?
        public var status: OneSignal.InAppMessageDetail.Status?
        public var enabled: Bool?
        public var isActive: Bool?
        public var startTime: String?
        public var endTime: String?
        public var createdAt: String?
        public var createdSource: OneSignal.InAppMessageDetail.CreatedSource?
        public var labelIds: [String]?
        public var displayDuration: Int64?
        public var redisplayDelay: Int64?
        public var redisplayLimit: Int64?
        public var includedSegmentIds: [String]?
        public var excludedSegmentIds: [String]?
        public var triggers: [OneSignal.InAppMessageTriggerSet]?
        public var html: String?

        public init(
            id: String? = nil,
            appId: String? = nil,
            name: String? = nil,
            status: OneSignal.InAppMessageDetail.Status? = nil,
            enabled: Bool? = nil,
            isActive: Bool? = nil,
            startTime: String? = nil,
            endTime: String? = nil,
            createdAt: String? = nil,
            createdSource: OneSignal.InAppMessageDetail.CreatedSource? = nil,
            labelIds: [String]? = nil,
            displayDuration: Int64? = nil,
            redisplayDelay: Int64? = nil,
            redisplayLimit: Int64? = nil,
            includedSegmentIds: [String]? = nil,
            excludedSegmentIds: [String]? = nil,
            triggers: [OneSignal.InAppMessageTriggerSet]? = nil,
            html: String? = nil
        ) {
            self.id = id
            self.appId = appId
            self.name = name
            self.status = status
            self.enabled = enabled
            self.isActive = isActive
            self.startTime = startTime
            self.endTime = endTime
            self.createdAt = createdAt
            self.createdSource = createdSource
            self.labelIds = labelIds
            self.displayDuration = displayDuration
            self.redisplayDelay = redisplayDelay
            self.redisplayLimit = redisplayLimit
            self.includedSegmentIds = includedSegmentIds
            self.excludedSegmentIds = excludedSegmentIds
            self.triggers = triggers
            self.html = html
        }
    }
}

extension OneSignal.InAppMessageDetail.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "scheduled": .scheduled
            case "active": .active
            case "complete": .complete
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "scheduled"
        case .active: "active"
        case .complete: "complete"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension OneSignal.InAppMessageDetail.CreatedSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .other(let value): value
        }
    }
}

extension OneSignal.InAppMessageDetail {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case active
        case complete
        case disabled
        case other(String)
    }
}

extension OneSignal.InAppMessageDetail {
    public enum CreatedSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case other(String)
    }
}
