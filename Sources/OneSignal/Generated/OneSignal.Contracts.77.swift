public import OneSignal_Types

extension OneSignal.Path.App.Subscription.User {
    public struct Identity: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
        package let subscriptionId: String
    }
}

extension OneSignal.Path.App.Subscription.User {
    public var identity: OneSignal.Path.App.Subscription.User.Identity { .init(contract: contract, appId: appId, subscriptionId: subscriptionId) }
}

extension OneSignal.Path.App.Subscription.User.Identity {
    public func get() async throws(OneSignal.Failure) -> OneSignal.UserIdentityBody {
        try await self.contract.apps.subscriptions.user.identity.get(appId: self.appId, subscriptionId: self.subscriptionId)
    }

    public func update(identity: [String: String]? = nil) async throws(OneSignal.Failure) -> OneSignal.UserIdentityBody {
        try await self.contract.apps.subscriptions.user.identity.update(
            appId: self.appId,
            subscriptionId: self.subscriptionId,
            OneSignalContracts.API.Apps.Subscriptions.User.Identity.Request.Update(identity: identity)
        )
    }
}
