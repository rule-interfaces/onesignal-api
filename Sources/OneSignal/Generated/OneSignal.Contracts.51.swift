public import OneSignal_Types

extension OneSignal.Path.App {
    public struct Outcomes: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
    }
}

extension OneSignal.Path.App {
    public var outcomes: OneSignal.Path.App.Outcomes { .init(contract: contract, appId: appId) }
}

extension OneSignal.Path.App.Outcomes {
    public func get(
        outcomeNames: String,
        outcomeNames2: String? = nil,
        outcomeTimeRange: String? = nil,
        outcomePlatforms: String? = nil,
        outcomeAttribution: String? = nil
    ) async throws(OneSignal.Failure) -> OneSignal.OutcomesData {
        try await self.contract.apps.outcomes.get(
            appId: self.appId,
            OneSignalContracts.API.Apps.Outcomes.Request.GetQuery(
                outcomeNames: outcomeNames,
                outcomeNames2: outcomeNames2,
                outcomeTimeRange: outcomeTimeRange,
                outcomePlatforms: outcomePlatforms,
                outcomeAttribution: outcomeAttribution
            )
        )
    }
}
