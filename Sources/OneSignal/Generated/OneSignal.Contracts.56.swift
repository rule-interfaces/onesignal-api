public import OneSignal_Types

extension OneSignal.Path.App {
    public struct Activities: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
    }
}

extension OneSignal.Path.App {
    public var activities: OneSignal.Path.App.Activities { .init(contract: contract, appId: appId) }
}
