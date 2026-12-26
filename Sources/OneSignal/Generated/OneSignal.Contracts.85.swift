public import OneSignal_Types

extension OneSignal.Path.App {
    public struct InAppMessage: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
        package let inAppMessageId: String
    }
}

extension OneSignal.Path.App {
    public func inAppMessage(_ inAppMessageId: String) -> OneSignal.Path.App.InAppMessage { .init(contract: contract, appId: appId, inAppMessageId: inAppMessageId) }
}

extension OneSignal.Path.App.InAppMessage {
    public func get() async throws(OneSignal.Failure) -> OneSignal.InAppMessageDetailResponse {
        try await self.contract.apps.inAppMessages.get(appId: self.appId, inAppMessageId: self.inAppMessageId)
    }

    public func replace(isDraft: Bool, inAppMessage: OneSignal.UpdateInAppMessageInput) async throws(OneSignal.Failure) -> OneSignal.InAppMessageIdResponse {
        try await self.contract.apps.inAppMessages.replace(
            appId: self.appId,
            inAppMessageId: self.inAppMessageId,
            OneSignalContracts.API.Apps.InAppMessages.Request.Replace(isDraft: isDraft, inAppMessage: inAppMessage)
        )
    }

    public func delete() async throws(OneSignal.Failure) -> OneSignal.InAppMessageDeleteResponse {
        try await self.contract.apps.inAppMessages.delete(appId: self.appId, inAppMessageId: self.inAppMessageId)
    }
}
