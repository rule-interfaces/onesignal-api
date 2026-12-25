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
    public struct ProviderMetrics: ProviderMetrics.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, _ query: OneSignal.API.Apps.EmailAnalytics.ProviderMetrics.Request.GetQuery) async throws(OneSignal.Failure) -> OneSignal.EmailProviderMetricsResponse
        }
    }
}

extension OneSignal.API.Apps.EmailAnalytics.ProviderMetrics: HTTP.Interface {}

extension OneSignal.API.Apps.EmailAnalytics.ProviderMetrics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apps"
        \.appId
        "email_analytics/provider_metrics"
        HTTP.Query.form(OneSignal.API.Apps.EmailAnalytics.ProviderMetrics.Request.GetQuery.self)
    }
}

extension OneSignal.API.Apps.EmailAnalytics.ProviderMetrics {
    public enum Request {}
}

extension OneSignal.API.Apps.EmailAnalytics.ProviderMetrics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var domain: String
        public var start: String
        public var end: String

        public init(domain: String, start: String, end: String) {
            self.domain = domain
            self.start = start
            self.end = end
        }
    }
}
