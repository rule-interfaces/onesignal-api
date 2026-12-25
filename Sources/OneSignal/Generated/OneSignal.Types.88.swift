public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyMessageStats: Hashable, Sendable, JSON.Coded {
        public var totals: [String: Double]?

        public init(totals: [String: Double]? = nil) {
            self.totals = totals
        }
    }
}
