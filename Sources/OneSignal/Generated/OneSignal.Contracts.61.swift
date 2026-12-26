public import OneSignal_Types

extension OneSignal.Path.App.Users {
    public struct By: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
    }
}

extension OneSignal.Path.App.Users {
    public var by: OneSignal.Path.App.Users.By { .init(contract: contract, appId: appId) }
}
