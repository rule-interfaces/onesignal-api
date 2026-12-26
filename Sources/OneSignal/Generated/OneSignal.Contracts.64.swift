public import OneSignal_Types

extension OneSignal.Path.App.Users.Alias {
    public struct AliasLabelToDelete: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
        package let aliasLabel: String
        package let aliasId: String
        package let aliasLabelToDelete: String
    }
}

extension OneSignal.Path.App.Users.Alias {
    public func aliasLabelToDelete(_ aliasLabelToDelete: String) -> OneSignal.Path.App.Users.Alias.AliasLabelToDelete {
        .init(contract: contract, appId: appId, aliasLabel: aliasLabel, aliasId: aliasId, aliasLabelToDelete: aliasLabelToDelete)
    }
}

extension OneSignal.Path.App.Users.Alias.AliasLabelToDelete {
    public func delete() async throws(OneSignal.Failure) -> OneSignal.UserIdentityBody {
        try await self.contract.apps.users.by.identity.delete(appId: self.appId, aliasLabel: self.aliasLabel, aliasId: self.aliasId, aliasLabelToDelete: self.aliasLabelToDelete)
    }
}
