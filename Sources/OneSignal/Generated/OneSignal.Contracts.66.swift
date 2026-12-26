public import OneSignal_Types

extension OneSignal.Path.App {
    public struct SubscriptionsByToken: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
    }
}

extension OneSignal.Path.App {
    public var subscriptionsByToken: OneSignal.Path.App.SubscriptionsByToken { .init(contract: contract, appId: appId) }
}
