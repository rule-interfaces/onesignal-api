public import OneSignal_Types

extension OneSignal.Path.App.Journey {
    public struct Stats: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
        package let journeyId: String
    }
}

extension OneSignal.Path.App.Journey {
    public var stats: OneSignal.Path.App.Journey.Stats { .init(contract: contract, appId: appId, journeyId: journeyId) }
}

extension OneSignal.Path.App.Journey.Stats {
    public func get() async throws(OneSignal.Failure) -> OneSignal.JourneyStats { try await self.contract.apps.journeys.stats.get(appId: self.appId, journeyId: self.journeyId) }
}
