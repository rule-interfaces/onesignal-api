public import OneSignal_Types

extension OneSignal.Path.App.InAppMessage {
    public struct SetEnabled: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
        package let inAppMessageId: String
    }
}

extension OneSignal.Path.App.InAppMessage {
    public var setEnabled: OneSignal.Path.App.InAppMessage.SetEnabled { .init(contract: contract, appId: appId, inAppMessageId: inAppMessageId) }
}

extension OneSignal.Path.App.InAppMessage.SetEnabled {
    public func replace(enabled: Bool) async throws(OneSignal.Failure) -> OneSignal.InAppMessageStatusResponse {
        try await self.contract.apps.inAppMessages.setEnabled.replace(
            appId: self.appId,
            inAppMessageId: self.inAppMessageId,
            OneSignalContracts.API.Apps.InAppMessages.SetEnabled.Request.Replace(enabled: enabled)
        )
    }
}
