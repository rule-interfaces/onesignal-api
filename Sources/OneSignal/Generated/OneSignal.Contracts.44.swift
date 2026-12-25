extension OneSignal.Path {
    public struct Players: Sendable {
        let contract: OneSignal.API
        public var csvExport: OneSignal.Path.Players.CsvExport { .init(contract: contract) }

        public struct CsvExport: Sendable {
            let contract: OneSignal.API
            public func create(
                _ query: OneSignal.API.Players.CsvExport.Request.CreateQuery,
                _ request: OneSignal.API.Players.CsvExport.Request.Create
            ) async throws(OneSignal.Failure) -> OneSignal.ExportSubscriptionsSuccessResponse { try await self.contract.players.csvExport.create(query, request) }
        }
    }
}
