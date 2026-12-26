public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailProviderMetricsEvent: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metrics: OneSignal.EmailMetrics?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, metrics: OneSignal.EmailMetrics? = nil) {
            self.date = date
            self.metrics = metrics
        }
    }
}
