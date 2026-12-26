public import OneSignal_Types

extension OneSignal.Path {
    public struct Players: Sendable {
        package let contract: OneSignalContracts.API
    }
}

extension OneSignal.Path {
    public var players: OneSignal.Path.Players { .init(contract: contract) }
}
