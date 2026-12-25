public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OneSignal.API.Apps {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EmailAnalytics: EmailAnalytics.Interface, Sendable {
        public protocol Interface {
            var deliveryMetrics: OneSignal.API.Apps.EmailAnalytics.DeliveryMetrics { get }
            var providerMetrics: OneSignal.API.Apps.EmailAnalytics.ProviderMetrics { get }
            var providerMetricsTimeseries: OneSignal.API.Apps.EmailAnalytics.ProviderMetricsTimeseries { get }
        }
    }
}

extension OneSignal.API.Apps.EmailAnalytics: HTTP.Interface {}
