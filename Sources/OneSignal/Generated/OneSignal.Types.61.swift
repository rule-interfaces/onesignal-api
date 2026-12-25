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

extension OneSignal.Operator {
    public enum OperatorValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case oR
        case aND
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "OR": .oR
                case "AND": .aND
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .oR: "OR"
            case .aND: "AND"
            case .other(let value): value
            }
        }
    }
}
