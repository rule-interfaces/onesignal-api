public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryData: Hashable, Sendable, JSON.Coded {
        public var successful: Int64?
        public var failed: Int64?
        public var errored: Int64?
        public var converted: Int64?
        public var received: Int64?

        public init(successful: Int64? = nil, failed: Int64? = nil, errored: Int64? = nil, converted: Int64? = nil, received: Int64? = nil) {
            self.successful = successful
            self.failed = failed
            self.errored = errored
            self.converted = converted
            self.received = received
        }
    }
}
