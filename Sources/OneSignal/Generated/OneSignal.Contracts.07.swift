import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension OneSignal.API.Apps.EmailAnalytics {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProviderMetricsTimeseries: ProviderMetricsTimeseries.Interface, Sendable {
        public protocol Interface {
            func get(
                appId: String,
                _ query: OneSignal.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Request.GetQuery
            ) async throws(OneSignal.Failure) -> OneSignal.EmailProviderMetricsTimeseriesResponse
        }
    }
}

extension OneSignal.API.Apps.EmailAnalytics.ProviderMetricsTimeseries: HTTP.Interface {}

extension OneSignal.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apps"
        \.appId
        "email_analytics/provider_metrics_timeseries"
        HTTP.Query.form(OneSignal.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Request.GetQuery.self)
    }
}

extension OneSignal.API.Apps.EmailAnalytics.ProviderMetricsTimeseries {
    public enum Request {}
}

extension OneSignal.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var domain: String
        public var start: String
        public var end: String
        public var granularity: OneSignal.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Request.GetQuery.Granularity
        @Named("providers[]")
        public var providers: [String]?

        public init(domain: String, start: String, end: String, granularity: OneSignal.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Request.GetQuery.Granularity, providers: [String]? = nil) {
            self.domain = domain
            self.start = start
            self.end = end
            self.granularity = granularity
            self.providers = providers
        }
    }
}

extension OneSignal.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Request.GetQuery {
    public enum Granularity: String, Hashable, Sendable, Form.Coded {
        case hourly
        case daily
        case monthly
    }
}
