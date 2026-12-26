public import Coder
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
    public struct ProviderMetrics: ProviderMetrics.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, _ query: OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetrics.Request.GetQuery) async throws(OneSignal.Failure) -> OneSignal.EmailProviderMetricsResponse
        }
    }
}

extension OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetrics: HTTP.Interface {}

extension OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetrics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apps"
        \.appId
        "email_analytics/provider_metrics"
        HTTP.Query.form(OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetrics.Request.GetQuery.self)
    }
}

extension OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetrics {
    public enum Request {}
}

extension OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetrics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var domain: String
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(domain: String, start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.domain = domain
            self.start = start
            self.end = end
        }
    }
}
