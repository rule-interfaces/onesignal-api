public import OneSignal_Types

extension OneSignal.Path.App.Journey {
    public struct Nodes: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
        package let journeyId: String
    }
}

extension OneSignal.Path.App.Journey {
    public var nodes: OneSignal.Path.App.Journey.Nodes { .init(contract: contract, appId: appId, journeyId: journeyId) }
}
