public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailWarmUpStage: Hashable, Sendable, JSON.Coded {
        public var start: String
        public var end: String
        public var quota: Int64
        public var acked: Bool?

        public init(start: String, end: String, quota: Int64, acked: Bool? = nil) {
            self.start = start
            self.end = end
            self.quota = quota
            self.acked = acked
        }
    }
}
