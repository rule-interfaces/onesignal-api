public import OneSignal_Types

extension OneSignal.Path.App {
    public struct EmailAnalytics: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
    }
}

extension OneSignal.Path.App {
    public var emailAnalytics: OneSignal.Path.App.EmailAnalytics { .init(contract: contract, appId: appId) }
}
