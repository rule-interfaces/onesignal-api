public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import OneSignal_Types

extension OneSignalContracts.API.Apps.EmailAnalytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProviderMetricsTimeseries: ProviderMetricsTimeseries.Interface, Sendable {
        public protocol Interface {
            func get(
                appId: String,
                _ query: OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Request.GetQuery
            ) async throws(OneSignal.Failure) -> OneSignal.EmailProviderMetricsTimeseriesResponse
        }
    }
}

extension OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetricsTimeseries: HTTP.Interface {}

extension OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apps"
        \.appId
        "email_analytics/provider_metrics_timeseries"
        HTTP.Query.form(OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Request.GetQuery.self)
    }
}

extension OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetricsTimeseries {
    public enum Request {}
}

extension OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var domain: String
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var granularity: OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Request.GetQuery.Granularity
        @Named("providers[]")
        public var providers: [String]?

        public init(
            domain: String,
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            granularity: OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Request.GetQuery.Granularity,
            providers: [String]? = nil
        ) {
            self.domain = domain
            self.start = start
            self.end = end
            self.granularity = granularity
            self.providers = providers
        }
    }
}

extension OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Request.GetQuery.Granularity {
    public var description: String { rawValue }
}

extension OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Request.GetQuery {
    public enum Granularity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hourly
        case daily
        case monthly
    }
}
