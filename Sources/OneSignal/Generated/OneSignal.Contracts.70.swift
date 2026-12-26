public import JSON
public import OneSignal_Types

extension OneSignal.Path.App.Auth {
    public struct Token: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
        package let tokenId: String
    }
}

extension OneSignal.Path.App.Auth {
    public func token(_ tokenId: String) -> OneSignal.Path.App.Auth.Token { .init(contract: contract, appId: appId, tokenId: tokenId) }
}

extension OneSignal.Path.App.Auth.Token {
    public func update(
        name: String? = nil,
        ipAllowlistMode: OneSignalContracts.API.Apps.Auth.Tokens.Request.Update.IpAllowlistMode? = nil,
        ipAllowlist: [String]? = nil
    ) async throws(OneSignal.Failure) -> JSON {
        try await self.contract.apps.auth.tokens.update(
            appId: self.appId,
            tokenId: self.tokenId,
            OneSignalContracts.API.Apps.Auth.Tokens.Request.Update(name: name, ipAllowlistMode: ipAllowlistMode, ipAllowlist: ipAllowlist)
        )
    }

    public func delete() async throws(OneSignal.Failure) -> JSON { try await self.contract.apps.auth.tokens.delete(appId: self.appId, tokenId: self.tokenId) }

    public func rotate() async throws(OneSignal.Failure) -> OneSignal.CreateApiKeyResponse { try await self.contract.apps.auth.tokens.rotate(appId: self.appId, tokenId: self.tokenId) }
}
