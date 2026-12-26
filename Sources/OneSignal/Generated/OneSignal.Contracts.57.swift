public import OneSignal_Types

extension OneSignal.Path.App.Activities {
    public struct Activity: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
    }
}

extension OneSignal.Path.App.Activities {
    public var activity: OneSignal.Path.App.Activities.Activity { .init(contract: contract, appId: appId) }
}
