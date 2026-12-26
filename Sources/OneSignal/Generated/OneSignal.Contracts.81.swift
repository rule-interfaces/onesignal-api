public import OneSignal_Types

extension OneSignal.Path.App {
    public struct Journey: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
        package let journeyId: String
    }
}

extension OneSignal.Path.App {
    public func journey(_ journeyId: String) -> OneSignal.Path.App.Journey { .init(contract: contract, appId: appId, journeyId: journeyId) }
}

extension OneSignal.Path.App.Journey {
    public func get() async throws(OneSignal.Failure) -> OneSignal.Journey { try await self.contract.apps.journeys.get(appId: self.appId, journeyId: self.journeyId) }

    public func update(
        name: String? = nil,
        description: String? = nil,
        audience: OneSignal.JourneyAudience? = nil,
        earlyExit: OneSignal.JourneyEarlyExit? = nil,
        reentryRules: OneSignal.JourneyReentryRules? = nil,
        schedule: OneSignal.JourneySchedule? = nil,
        nodes: [OneSignal.JourneyNode]? = nil,
        state: OneSignalContracts.API.Apps.Journeys.Request.Update.State? = nil,
        concurrencyKey: String? = nil
    ) async throws(OneSignal.Failure) -> OneSignal.Journey {
        try await self.contract.apps.journeys.update(
            appId: self.appId,
            journeyId: self.journeyId,
            OneSignalContracts.API.Apps.Journeys.Request.Update(
                name: name,
                description: description,
                audience: audience,
                earlyExit: earlyExit,
                reentryRules: reentryRules,
                schedule: schedule,
                nodes: nodes,
                state: state,
                concurrencyKey: concurrencyKey
            )
        )
    }

    public func delete() async throws(OneSignal.Failure) -> OneSignal.GenericSuccessBoolResponse { try await self.contract.apps.journeys.delete(appId: self.appId, journeyId: self.journeyId) }

    public func duplicate(overrides: OneSignal.DuplicateJourneyOverrides? = nil) async throws(OneSignal.Failure) -> OneSignal.Journey {
        try await self.contract.apps.journeys.duplicate(appId: self.appId, journeyId: self.journeyId, OneSignalContracts.API.Apps.Journeys.Request.Duplicate(overrides: overrides))
    }
}
