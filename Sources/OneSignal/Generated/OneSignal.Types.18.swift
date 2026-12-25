import Coder_Macros
public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailReputationResponse: Hashable, Sendable, JSON.Coded {
        @Named("last_24_hours")
        public var last24Hours: OneSignal.EmailReputationWindow?
        @Named("last_7_days")
        public var last7Days: OneSignal.EmailReputationWindow?
        @Named("last_30_days")
        public var last30Days: OneSignal.EmailReputationWindow?

        public init(last24Hours: OneSignal.EmailReputationWindow? = nil, last7Days: OneSignal.EmailReputationWindow? = nil, last30Days: OneSignal.EmailReputationWindow? = nil) {
            self.last24Hours = last24Hours
            self.last7Days = last7Days
            self.last30Days = last30Days
        }
    }
}
