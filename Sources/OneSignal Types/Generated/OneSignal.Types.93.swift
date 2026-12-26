public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InAppMessageListItem: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var appId: String?
        public var name: String?
        public var status: OneSignal.InAppMessageListItem.Status?
        public var enabled: Bool?
        public var isActive: Bool?
        public var startTime: String?
        public var endTime: String?
        public var createdAt: String?
        public var createdSource: OneSignal.InAppMessageListItem.CreatedSource?
        public var labelIds: [String]?

        public init(
            id: String? = nil,
            appId: String? = nil,
            name: String? = nil,
            status: OneSignal.InAppMessageListItem.Status? = nil,
            enabled: Bool? = nil,
            isActive: Bool? = nil,
            startTime: String? = nil,
            endTime: String? = nil,
            createdAt: String? = nil,
            createdSource: OneSignal.InAppMessageListItem.CreatedSource? = nil,
            labelIds: [String]? = nil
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
        }
    }
}

extension OneSignal.InAppMessageListItem.Status {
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

extension OneSignal.InAppMessageListItem.CreatedSource {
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

extension OneSignal.InAppMessageListItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case active
        case complete
        case disabled
        case other(String)
    }
}

extension OneSignal.InAppMessageListItem {
    public enum CreatedSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case other(String)
    }
}
