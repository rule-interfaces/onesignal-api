public import OneSignal_Types

extension OneSignal.Path.Notifications {
    public struct CountUnsaved: Sendable {
        package let contract: OneSignalContracts.API
    }
}

extension OneSignal.Path.Notifications {
    public var countUnsaved: OneSignal.Path.Notifications.CountUnsaved { .init(contract: contract) }
}

extension OneSignal.Path.Notifications.CountUnsaved {
    public func create(
        appId: String,
        includedSegments: [String]? = nil,
        excludedSegments: [String]? = nil,
        filters: [OneSignal.FilterExpression]? = nil,
        includeAliases: [String: [String]]? = nil,
        targetChannel: OneSignalContracts.API.Notifications.CountUnsaved.Request.Create.TargetChannel? = nil
    ) async throws(OneSignal.Failure) -> OneSignal.EstimateNotificationRecipientsSuccessResponse {
        try await self.contract.notifications.countUnsaved.create(
            OneSignalContracts.API.Notifications.CountUnsaved.Request.Create(
                appId: appId,
                includedSegments: includedSegments,
                excludedSegments: excludedSegments,
                filters: filters,
                includeAliases: includeAliases,
                targetChannel: targetChannel
            )
        )
    }
}
