public import OneSignal_Types

extension OneSignal.Path.App {
    public struct Journeys: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
    }
}

extension OneSignal.Path.App {
    public var journeys: OneSignal.Path.App.Journeys { .init(contract: contract, appId: appId) }
}

extension OneSignal.Path.App.Journeys {
    public func get(cursor: String? = nil, limit: Int64? = nil) async throws(OneSignal.Failure) -> OneSignal.JourneyListResponse {
        try await self.contract.apps.journeys.get(appId: self.appId, OneSignalContracts.API.Apps.Journeys.Request.GetAppIdQuery(cursor: cursor, limit: limit))
    }

    public func create(
        name: String,
        description: String? = nil,
        audience: OneSignal.JourneyAudience? = nil,
        earlyExit: OneSignal.JourneyEarlyExit? = nil,
        reentryRules: OneSignal.JourneyReentryRules? = nil,
        schedule: OneSignal.JourneySchedule? = nil,
        nodes: [OneSignal.JourneyNode]? = nil
    ) async throws(OneSignal.Failure) -> OneSignal.Journey {
        try await self.contract.apps.journeys.create(
            appId: self.appId,
            OneSignalContracts.API.Apps.Journeys.Request.Create(
                name: name,
                description: description,
                audience: audience,
                earlyExit: earlyExit,
                reentryRules: reentryRules,
                schedule: schedule,
                nodes: nodes
            )
        )
    }
}
