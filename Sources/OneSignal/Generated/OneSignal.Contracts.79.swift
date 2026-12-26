public import JSON
public import OneSignal_Types

extension OneSignal.Path.App {
    public struct Token: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
        package let tokenType: String
        package let token: String
    }
}

extension OneSignal.Path.App {
    public func token(_ tokenType: String, _ token: String) -> OneSignal.Path.App.Token { .init(contract: contract, appId: appId, tokenType: tokenType, token: token) }
}

extension OneSignal.Path.App.Token {
    public func update(subscription: OneSignal.Subscription? = nil) async throws(OneSignal.Failure) -> JSON {
        try await self.contract.apps.subscriptionsByToken.update(
            appId: self.appId,
            tokenType: self.tokenType,
            token: self.token,
            OneSignalContracts.API.Apps.SubscriptionsByToken.Request.Update(subscription: subscription)
        )
    }
}
