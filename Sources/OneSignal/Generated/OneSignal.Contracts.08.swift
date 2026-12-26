public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OneSignalContracts.API.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EmailAnalytics: EmailAnalytics.Interface, Sendable {
        public protocol Interface {
            var deliveryMetrics: OneSignalContracts.API.Apps.EmailAnalytics.DeliveryMetrics { get }
            var providerMetrics: OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetrics { get }
            var providerMetricsTimeseries: OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetricsTimeseries { get }
        }
    }
}

extension OneSignalContracts.API.Apps.EmailAnalytics: HTTP.Interface {}
