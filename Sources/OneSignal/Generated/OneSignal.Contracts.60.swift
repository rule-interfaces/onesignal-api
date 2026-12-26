public import HTTP
public import HTTP_Router_Reply
public import OneSignal_Types

extension OneSignal.Path.App {
    public struct Users: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
    }
}

extension OneSignal.Path.App {
    public var users: OneSignal.Path.App.Users { .init(contract: contract, appId: appId) }
}

extension OneSignal.Path.App.Users {
    public func callAsFunction(
        properties: OneSignal.PropertiesObject? = nil,
        identity: [String: String]? = nil,
        subscriptions: [OneSignal.Subscription]? = nil
    ) async throws(OneSignal.Failure) -> OneSignal.User {
        try await self.contract.apps.users(
            appId: self.appId,
            OneSignalContracts.API.Apps.Users.RequestValues.CallAsFunction(properties: properties, identity: identity, subscriptions: subscriptions)
        ).body
    }

    public func reply(
        properties: OneSignal.PropertiesObject? = nil,
        identity: [String: String]? = nil,
        subscriptions: [OneSignal.Subscription]? = nil
    ) async throws(OneSignal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, OneSignal.User> {
        try await self.contract.apps.users(appId: self.appId, OneSignalContracts.API.Apps.Users.RequestValues.CallAsFunction(properties: properties, identity: identity, subscriptions: subscriptions))
    }
}
