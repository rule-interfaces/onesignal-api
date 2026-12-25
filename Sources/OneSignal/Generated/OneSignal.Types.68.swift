public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailReputationWindow: Hashable, Sendable, JSON.Coded {
        public var bounceRate: Double?
        public var complaintRate: Double?

        public init(bounceRate: Double? = nil, complaintRate: Double? = nil) {
            self.bounceRate = bounceRate
            self.complaintRate = complaintRate
        }
    }
}
