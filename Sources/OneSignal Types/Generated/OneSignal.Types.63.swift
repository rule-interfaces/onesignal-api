public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailWarmUp: Hashable, Sendable, JSON.Coded {
        public var stages: [OneSignal.EmailWarmUpStage]?
        public var strategy: OneSignal.EmailWarmUp.Strategy?
        public var status: OneSignal.EmailWarmUp.Status?
        public var isLive: Bool?

        public init(stages: [OneSignal.EmailWarmUpStage]? = nil, strategy: OneSignal.EmailWarmUp.Strategy? = nil, status: OneSignal.EmailWarmUp.Status? = nil, isLive: Bool? = nil) {
            self.stages = stages
            self.strategy = strategy
            self.status = status
            self.isLive = isLive
        }
    }
}

extension OneSignal.EmailWarmUp.Strategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "recommended": .recommended
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .recommended: "recommended"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension OneSignal.EmailWarmUp.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initializing": .initializing
            case "draft": .draft
            case "active": .active
            case "finished": .finished
            case "canceled": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initializing: "initializing"
        case .draft: "draft"
        case .active: "active"
        case .finished: "finished"
        case .canceled: "canceled"
        case .other(let value): value
        }
    }
}

extension OneSignal.EmailWarmUp {
    public enum Strategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case recommended
        case custom
        case other(String)
    }
}

extension OneSignal.EmailWarmUp {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initializing
        case draft
        case active
        case finished
        case canceled
        case other(String)
    }
}
