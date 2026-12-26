public import OneSignal_Types

extension OneSignal.Path.App.Users.Alias {
    public struct Identity: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
        package let aliasLabel: String
        package let aliasId: String
    }
}

extension OneSignal.Path.App.Users.Alias {
    public var identity: OneSignal.Path.App.Users.Alias.Identity { .init(contract: contract, appId: appId, aliasLabel: aliasLabel, aliasId: aliasId) }
}

extension OneSignal.Path.App.Users.Alias.Identity {
    public func get() async throws(OneSignal.Failure) -> OneSignal.UserIdentityBody {
        try await self.contract.apps.users.by.identity.get(appId: self.appId, aliasLabel: self.aliasLabel, aliasId: self.aliasId)
    }

    public func update(identity: [String: String]? = nil) async throws(OneSignal.Failure) -> OneSignal.UserIdentityBody {
        try await self.contract.apps.users.by.identity.update(
            appId: self.appId,
            aliasLabel: self.aliasLabel,
            aliasId: self.aliasId,
            OneSignalContracts.API.Apps.Users.By.Identity.Request.Update(identity: identity)
        )
    }
}
