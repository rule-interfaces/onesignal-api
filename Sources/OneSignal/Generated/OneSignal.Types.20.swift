public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailProviderMetricsTimeseriesResponse: Hashable, Sendable, JSON.Coded {
        public var events: [OneSignal.EmailProviderMetricsEvent]?

        public init(events: [OneSignal.EmailProviderMetricsEvent]? = nil) {
            self.events = events
        }
    }
}
