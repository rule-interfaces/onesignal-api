public import OneSignal_Types

extension OneSignal.Path.App {
    public struct Subscription: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
        package let subscriptionId: String
    }
}

extension OneSignal.Path.App {
    public func subscription(_ subscriptionId: String) -> OneSignal.Path.App.Subscription { .init(contract: contract, appId: appId, subscriptionId: subscriptionId) }
}

extension OneSignal.Path.App.Subscription {
    public func update(subscription: OneSignal.Subscription? = nil) async throws(OneSignal.Failure) {
        try await self.contract.apps.subscriptions.update(appId: self.appId, subscriptionId: self.subscriptionId, OneSignalContracts.API.Apps.Subscriptions.Request.Update(subscription: subscription))
    }

    public func delete() async throws(OneSignal.Failure) { try await self.contract.apps.subscriptions.delete(appId: self.appId, subscriptionId: self.subscriptionId) }
}
