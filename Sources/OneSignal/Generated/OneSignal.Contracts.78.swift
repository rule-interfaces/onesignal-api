public import OneSignal_Types

extension OneSignal.Path.App.Subscription {
    public struct Owner: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
        package let subscriptionId: String
    }
}

extension OneSignal.Path.App.Subscription {
    public var owner: OneSignal.Path.App.Subscription.Owner { .init(contract: contract, appId: appId, subscriptionId: subscriptionId) }
}

extension OneSignal.Path.App.Subscription.Owner {
    public func update(identity: [String: String]? = nil) async throws(OneSignal.Failure) -> OneSignal.UserIdentityBody {
        try await self.contract.apps.subscriptions.owner.update(
            appId: self.appId,
            subscriptionId: self.subscriptionId,
            OneSignalContracts.API.Apps.Subscriptions.Owner.Request.Update(identity: identity)
        )
    }
}
