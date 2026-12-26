public import OneSignal_Types

extension OneSignal.Path.App {
    public struct Notifications: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
    }
}

extension OneSignal.Path.App {
    public var notifications: OneSignal.Path.App.Notifications { .init(contract: contract, appId: appId) }
}
