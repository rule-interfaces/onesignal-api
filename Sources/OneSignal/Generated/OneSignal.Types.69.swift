public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailProviderMetrics: Hashable, Sendable, JSON.Coded {
        public var provider: String?
        public var metrics: OneSignal.EmailMetrics?

        public init(provider: String? = nil, metrics: OneSignal.EmailMetrics? = nil) {
            self.provider = provider
            self.metrics = metrics
        }
    }
}
