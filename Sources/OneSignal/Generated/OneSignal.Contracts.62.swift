public import HTTP
public import HTTP_Router_Reply
public import OneSignal_Types

extension OneSignal.Path.App.Users {
    public struct Alias: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
        package let aliasLabel: String
        package let aliasId: String
    }
}

extension OneSignal.Path.App.Users {
    public func alias(_ aliasLabel: String, _ aliasId: String) -> OneSignal.Path.App.Users.Alias { .init(contract: contract, appId: appId, aliasLabel: aliasLabel, aliasId: aliasId) }
}

extension OneSignal.Path.App.Users.Alias {
    public func get() async throws(OneSignal.Failure) -> OneSignal.User { try await self.contract.apps.users.by.get(appId: self.appId, aliasLabel: self.aliasLabel, aliasId: self.aliasId) }

    public func update(
        properties: OneSignal.PropertiesObject? = nil,
        refreshDeviceMetadata: Bool? = nil,
        deltas: OneSignal.PropertiesDeltas? = nil
    ) async throws(OneSignal.Failure) -> OneSignal.PropertiesBody {
        try await self.contract.apps.users.by.update(
            appId: self.appId,
            aliasLabel: self.aliasLabel,
            aliasId: self.aliasId,
            OneSignalContracts.API.Apps.Users.By.Request.Update(properties: properties, refreshDeviceMetadata: refreshDeviceMetadata, deltas: deltas)
        )
    }

    public func delete() async throws(OneSignal.Failure) { try await self.contract.apps.users.by.delete(appId: self.appId, aliasLabel: self.aliasLabel, aliasId: self.aliasId) }

    public func subscriptions(subscription: OneSignal.Subscription? = nil) async throws(OneSignal.Failure) -> OneSignal.SubscriptionBody {
        try await self.contract.apps.users.by.subscriptions(
            appId: self.appId,
            aliasLabel: self.aliasLabel,
            aliasId: self.aliasId,
            OneSignalContracts.API.Apps.Users.By.Request.Subscriptions(subscription: subscription)
        ).body
    }

    public func subscriptionsReply(subscription: OneSignal.Subscription? = nil) async throws(OneSignal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, OneSignal.SubscriptionBody> {
        try await self.contract.apps.users.by.subscriptions(
            appId: self.appId,
            aliasLabel: self.aliasLabel,
            aliasId: self.aliasId,
            OneSignalContracts.API.Apps.Users.By.Request.Subscriptions(subscription: subscription)
        )
    }
}
