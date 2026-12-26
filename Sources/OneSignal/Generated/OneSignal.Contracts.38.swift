public import OneSignal_Types

extension OneSignal {
    public struct Path: Sendable {
        package let contract: OneSignalContracts.API

        public init(_ api: OneSignalContracts.API) { contract = api }
    }
}
