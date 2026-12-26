public import OneSignal_Types

extension OneSignal.Path.Journeys {
    public struct Schema: Sendable {
        package let contract: OneSignalContracts.API
    }
}

extension OneSignal.Path.Journeys {
    public var schema: OneSignal.Path.Journeys.Schema { .init(contract: contract) }
}

extension OneSignal.Path.Journeys.Schema {
    public func get(operation: OneSignalContracts.API.Journeys.Schema.Request.GetQuery.Operation) async throws(OneSignal.Failure) -> OneSignal.JourneySchemaResponse {
        try await self.contract.journeys.schema.get(OneSignalContracts.API.Journeys.Schema.Request.GetQuery(operation: operation))
    }
}
