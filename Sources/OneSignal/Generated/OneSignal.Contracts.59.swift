public import OneSignal_Types

extension OneSignal.Path.App {
    public struct LiveActivities: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
    }
}

extension OneSignal.Path.App {
    public var liveActivities: OneSignal.Path.App.LiveActivities { .init(contract: contract, appId: appId) }
}
