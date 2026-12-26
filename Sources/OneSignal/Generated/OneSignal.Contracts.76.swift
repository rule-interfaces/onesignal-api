public import OneSignal_Types

extension OneSignal.Path.App.Subscription {
    public struct User: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
        package let subscriptionId: String
    }
}

extension OneSignal.Path.App.Subscription {
    public var user: OneSignal.Path.App.Subscription.User { .init(contract: contract, appId: appId, subscriptionId: subscriptionId) }
}
