public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyEventAttribute: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var `operator`: OneSignal.JourneyEventAttribute.Operator
        public var value: String?

        public init(key: String, operator: OneSignal.JourneyEventAttribute.Operator, value: String? = nil) {
            self.key = key
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension OneSignal.JourneyEventAttribute {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case equal
        case notEqual
        case less
        case lessOrEqual
        case greaterOrEqual
        case greater
        case `is`
        case isNot
        case exists
        case notExists
        case before
        case after
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "equal": .equal
                case "not_equal": .notEqual
                case "less": .less
                case "less_or_equal": .lessOrEqual
                case "greater_or_equal": .greaterOrEqual
                case "greater": .greater
                case "is": .`is`
                case "is_not": .isNot
                case "exists": .exists
                case "not_exists": .notExists
                case "before": .before
                case "after": .after
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .equal: "equal"
            case .notEqual: "not_equal"
            case .less: "less"
            case .lessOrEqual: "less_or_equal"
            case .greaterOrEqual: "greater_or_equal"
            case .greater: "greater"
            case .`is`: "is"
            case .isNot: "is_not"
            case .exists: "exists"
            case .notExists: "not_exists"
            case .before: "before"
            case .after: "after"
            case .other(let value): value
            }
        }
    }
}
