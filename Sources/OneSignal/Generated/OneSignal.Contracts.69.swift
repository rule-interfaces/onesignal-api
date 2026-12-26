public import OneSignal_Types

extension OneSignal.Path.App.Auth {
    public struct Tokens: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
    }
}

extension OneSignal.Path.App.Auth {
    public var tokens: OneSignal.Path.App.Auth.Tokens { .init(contract: contract, appId: appId) }
}

extension OneSignal.Path.App.Auth.Tokens {
    public func get() async throws(OneSignal.Failure) -> OneSignal.ApiKeyTokensListResponse { try await self.contract.apps.auth.tokens.get(appId: self.appId) }

    public func create(
        name: String? = nil,
        ipAllowlistMode: OneSignalContracts.API.Apps.Auth.Tokens.Request.Create.IpAllowlistMode? = nil,
        ipAllowlist: [String]? = nil
    ) async throws(OneSignal.Failure) -> OneSignal.CreateApiKeyResponse {
        try await self.contract.apps.auth.tokens.create(
            appId: self.appId,
            OneSignalContracts.API.Apps.Auth.Tokens.Request.Create(name: name, ipAllowlistMode: ipAllowlistMode, ipAllowlist: ipAllowlist)
        )
    }
}
