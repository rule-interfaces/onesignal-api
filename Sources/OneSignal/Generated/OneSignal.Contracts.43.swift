public import OneSignal_Types

extension OneSignal.Path {
    public struct Journeys: Sendable {
        package let contract: OneSignalContracts.API
    }
}

extension OneSignal.Path {
    public var journeys: OneSignal.Path.Journeys { .init(contract: contract) }
}
