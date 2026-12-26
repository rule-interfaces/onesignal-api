public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Operator: Hashable, Sendable, JSON.Coded {
        public var `operator`: OneSignal.Operator.OperatorValue?

        public init(operator: OneSignal.Operator.OperatorValue? = nil) {
            self.`operator` = `operator`
        }
    }
}

extension OneSignal.Operator.OperatorValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OR": .or
            case "AND": .and
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .or: "OR"
        case .and: "AND"
        case .other(let value): value
        }
    }
}

extension OneSignal.Operator {
    public enum OperatorValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case or
        case and
        case other(String)
    }
}
