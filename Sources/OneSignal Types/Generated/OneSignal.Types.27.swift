public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PropertiesDeltas: Hashable, Sendable, JSON.Coded {
        public var sessionTime: Int64?
        public var sessionCount: Int64?
        public var purchases: [OneSignal.Purchase]?

        public init(sessionTime: Int64? = nil, sessionCount: Int64? = nil, purchases: [OneSignal.Purchase]? = nil) {
            self.sessionTime = sessionTime
            self.sessionCount = sessionCount
            self.purchases = purchases
        }
    }
}
