public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailWarmUpRequest: Hashable, Sendable, JSON.Coded {
        public var stages: [OneSignal.EmailWarmUpStage]
        public var strategy: OneSignal.EmailWarmUpRequest.Strategy?

        public init(stages: [OneSignal.EmailWarmUpStage], strategy: OneSignal.EmailWarmUpRequest.Strategy? = nil) {
            self.stages = stages
            self.strategy = strategy
        }
    }
}

extension OneSignal.EmailWarmUpRequest.Strategy {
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

extension OneSignal.EmailWarmUpRequest {
    public enum Strategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case recommended
        case custom
        case other(String)
    }
}
