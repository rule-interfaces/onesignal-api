public import OneSignal_Types

extension OneSignal.Path.App {
    public struct InAppMessages: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
    }
}

extension OneSignal.Path.App {
    public var inAppMessages: OneSignal.Path.App.InAppMessages { .init(contract: contract, appId: appId) }
}

extension OneSignal.Path.App.InAppMessages {
    public func get(limit: Int64? = nil, offset: Int64? = nil) async throws(OneSignal.Failure) -> OneSignal.InAppMessageListResponse {
        try await self.contract.apps.inAppMessages.get(appId: self.appId, OneSignalContracts.API.Apps.InAppMessages.Request.GetAppIdQuery(limit: limit, offset: offset))
    }

    public func create(isDraft: Bool, inAppMessage: OneSignal.CreateInAppMessageInput) async throws(OneSignal.Failure) -> OneSignal.InAppMessageIdResponse {
        try await self.contract.apps.inAppMessages.create(appId: self.appId, OneSignalContracts.API.Apps.InAppMessages.Request.Create(isDraft: isDraft, inAppMessage: inAppMessage))
    }
}
