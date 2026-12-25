public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailProviderMetricsEvent: Hashable, Sendable, JSON.Coded {
        public var date: String?
        public var metrics: OneSignal.EmailMetrics?

        public init(date: String? = nil, metrics: OneSignal.EmailMetrics? = nil) {
            self.date = date
            self.metrics = metrics
        }
    }
}
