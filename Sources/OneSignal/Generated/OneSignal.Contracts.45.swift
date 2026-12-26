public import OneSignal_Types

extension OneSignal.Path {
    public struct Organizations: Sendable {
        package let contract: OneSignalContracts.API
    }
}

extension OneSignal.Path {
    public var organizations: OneSignal.Path.Organizations { .init(contract: contract) }
}
