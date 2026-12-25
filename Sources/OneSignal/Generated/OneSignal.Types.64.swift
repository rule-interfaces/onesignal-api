public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutcomeData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var value: Int64
        public var aggregation: OneSignal.OutcomeData.Aggregation

        public init(id: String, value: Int64, aggregation: OneSignal.OutcomeData.Aggregation) {
            self.id = id
            self.value = value
            self.aggregation = aggregation
        }
    }
}

extension OneSignal.OutcomeData {
    public enum Aggregation: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case sum
        case count
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "sum": .sum
                case "count": .count
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .sum: "sum"
            case .count: "count"
            case .other(let value): value
            }
        }
    }
}
