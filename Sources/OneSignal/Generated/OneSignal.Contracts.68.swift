public import OneSignal_Types

extension OneSignal.Path.App {
    public struct Auth: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
    }
}

extension OneSignal.Path.App {
    public var auth: OneSignal.Path.App.Auth { .init(contract: contract, appId: appId) }
}
