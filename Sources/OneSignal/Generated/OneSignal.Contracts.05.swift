public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension OneSignal.API.Apps.EmailAnalytics {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeliveryMetrics: DeliveryMetrics.Interface, Sendable {
        public protocol Interface {
            func get(appId: String) async throws(OneSignal.Failure) -> OneSignal.EmailReputationResponse
        }
    }
}

extension OneSignal.API.Apps.EmailAnalytics.DeliveryMetrics: HTTP.Interface {}

extension OneSignal.API.Apps.EmailAnalytics.DeliveryMetrics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apps"
        \.appId
        "email_analytics/delivery_metrics"
    }
}
