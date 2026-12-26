public import OneSignal_Types

extension OneSignal.Path.App {
    public struct Segments: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
    }
}

extension OneSignal.Path.App {
    public var segments: OneSignal.Path.App.Segments { .init(contract: contract, appId: appId) }
}

extension OneSignal.Path.App.Segments {
    public func list(offset: Int64? = nil, limit: Int64? = nil) async throws(OneSignal.Failure) -> OneSignal.GetSegmentsSuccessResponse {
        try await self.contract.apps.segments.list(appId: self.appId, OneSignalContracts.API.Apps.Segments.Request.ListQuery(offset: offset, limit: limit))
    }

    public func create(name: String, filters: [OneSignal.FilterExpression], id: String? = nil) async throws(OneSignal.Failure) -> OneSignal.CreateSegmentSuccessResponse {
        try await self.contract.apps.segments.create(appId: self.appId, OneSignalContracts.API.Apps.Segments.Request.Create(name: name, filters: filters, id: id))
    }
}
