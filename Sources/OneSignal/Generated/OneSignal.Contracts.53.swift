public import OneSignal_Types

extension OneSignal.Path.App.EmailAnalytics {
    public struct DeliveryMetrics: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
    }
}

extension OneSignal.Path.App.EmailAnalytics {
    public var deliveryMetrics: OneSignal.Path.App.EmailAnalytics.DeliveryMetrics { .init(contract: contract, appId: appId) }
}

extension OneSignal.Path.App.EmailAnalytics.DeliveryMetrics {
    public func get() async throws(OneSignal.Failure) -> OneSignal.EmailReputationResponse { try await self.contract.apps.emailAnalytics.deliveryMetrics.get(appId: self.appId) }
}
