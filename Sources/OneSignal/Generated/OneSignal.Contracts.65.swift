public import OneSignal_Types

extension OneSignal.Path.App {
    public struct Subscriptions: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
    }
}

extension OneSignal.Path.App {
    public var subscriptions: OneSignal.Path.App.Subscriptions { .init(contract: contract, appId: appId) }
}
