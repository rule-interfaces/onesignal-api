extension OneSignal.Path {
    public struct Journeys: Sendable {
        let contract: OneSignal.API
        public var schema: OneSignal.Path.Journeys.Schema { .init(contract: contract) }

        public struct Schema: Sendable {
            let contract: OneSignal.API
            public func get(operation: OneSignal.API.Journeys.Schema.Request.GetQuery.Operation) async throws(OneSignal.Failure) -> OneSignal.JourneySchemaResponse {
                try await self.contract.journeys.schema.get(OneSignal.API.Journeys.Schema.Request.GetQuery(operation: operation))
            }
        }
    }
}
