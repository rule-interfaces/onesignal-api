public import OneSignal_Types

extension OneSignal.Path {
    public struct Organization: Sendable {
        package let contract: OneSignalContracts.API
        package let organizationId: String
    }
}

extension OneSignal.Path {
    public func organization(_ organizationId: String) -> OneSignal.Path.Organization { .init(contract: contract, organizationId: organizationId) }
}
