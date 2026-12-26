public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InAppMessageTriggerCondition: Hashable, Sendable, JSON.Coded {
        public var kind: OneSignal.InAppMessageTriggerCondition.Kind
        public var `operator`: OneSignal.InAppMessageTriggerCondition.Operator
        public var id: String?
        public var property: String?
        public var value: JSON?

        public init(kind: OneSignal.InAppMessageTriggerCondition.Kind, operator: OneSignal.InAppMessageTriggerCondition.Operator, id: String? = nil, property: String? = nil, value: JSON? = nil) {
            self.kind = kind
            self.`operator` = `operator`
            self.id = id
            self.property = property
            self.value = value
        }
    }
}

extension OneSignal.InAppMessageTriggerCondition.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom": .custom
            case "session_time": .sessionTime
            case "min_time_since": .minTimeSince
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "custom"
        case .sessionTime: "session_time"
        case .minTimeSince: "min_time_since"
        case .other(let value): value
        }
    }
}

extension OneSignal.InAppMessageTriggerCondition.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "greater": .greater
            case "less": .less
            case "greater_or_equal": .greaterOrEqual
            case "less_or_equal": .lessOrEqual
            case "equal": .equal
            case "not_equal": .notEqual
            case "exists": .exists
            case "not_exists": .notExists
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .greater: "greater"
        case .less: "less"
        case .greaterOrEqual: "greater_or_equal"
        case .lessOrEqual: "less_or_equal"
        case .equal: "equal"
        case .notEqual: "not_equal"
        case .exists: "exists"
        case .notExists: "not_exists"
        case .other(let value): value
        }
    }
}

extension OneSignal.InAppMessageTriggerCondition {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case sessionTime
        case minTimeSince
        case other(String)
    }
}

extension OneSignal.InAppMessageTriggerCondition {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greater
        case less
        case greaterOrEqual
        case lessOrEqual
        case equal
        case notEqual
        case exists
        case notExists
        case other(String)
    }
}
