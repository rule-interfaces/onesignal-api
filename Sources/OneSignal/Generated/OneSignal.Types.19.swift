public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailProviderMetricsResponse: Hashable, Sendable, JSON.Coded {
        public var providers: [OneSignal.EmailProviderMetrics]?

        public init(providers: [OneSignal.EmailProviderMetrics]? = nil) {
            self.providers = providers
        }
    }
}
