public import Form
public import OneSignal_Types

extension OneSignal.Path.App.InAppMessage {
    public struct Stats: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
        package let inAppMessageId: String
    }
}

extension OneSignal.Path.App.InAppMessage {
    public var stats: OneSignal.Path.App.InAppMessage.Stats { .init(contract: contract, appId: appId, inAppMessageId: inAppMessageId) }
}

extension OneSignal.Path.App.InAppMessage.Stats {
    public func get(
        groupBy: OneSignal.Joined<OneSignalContracts.API.Apps.InAppMessages.Stats.Request.GetQuery.GroupBy>? = nil,
        clickType: OneSignalContracts.API.Apps.InAppMessages.Stats.Request.GetQuery.ClickType? = nil,
        pageNames: OneSignal.Joined<String>? = nil,
        elementNames: OneSignal.Joined<String>? = nil,
        showDeletedPages: Bool? = nil,
        showDeletedElements: Bool? = nil
    ) async throws(OneSignal.Failure) -> OneSignal.InAppMessageStatsResponse {
        try await self.contract.apps.inAppMessages.stats.get(
            appId: self.appId,
            inAppMessageId: self.inAppMessageId,
            OneSignalContracts.API.Apps.InAppMessages.Stats.Request.GetQuery(
                groupBy: groupBy,
                clickType: clickType,
                pageNames: pageNames,
                elementNames: elementNames,
                showDeletedPages: showDeletedPages,
                showDeletedElements: showDeletedElements
            )
        )
    }
}
