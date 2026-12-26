public import OneSignal_Types

extension OneSignal.Path.Players {
    public struct CsvExport: Sendable {
        package let contract: OneSignalContracts.API
    }
}

extension OneSignal.Path.Players {
    public var csvExport: OneSignal.Path.Players.CsvExport { .init(contract: contract) }
}

extension OneSignal.Path.Players.CsvExport {
    public func create(
        _ query: OneSignalContracts.API.Players.CsvExport.Request.CreateQuery,
        _ request: OneSignalContracts.API.Players.CsvExport.Request.Create
    ) async throws(OneSignal.Failure) -> OneSignal.ExportSubscriptionsSuccessResponse {
        try await self.contract.players.csvExport.create(query, request)
    }
}
