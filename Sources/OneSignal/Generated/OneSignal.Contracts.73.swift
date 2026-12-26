public import OneSignal_Types

extension OneSignal.Path.App {
    public struct Segment: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
        package let segmentId: String
    }
}

extension OneSignal.Path.App {
    public func segment(_ segmentId: String) -> OneSignal.Path.App.Segment { .init(contract: contract, appId: appId, segmentId: segmentId) }
}

extension OneSignal.Path.App.Segment {
    public func get(includeSegmentDetail: Bool? = nil) async throws(OneSignal.Failure) -> OneSignal.GetSegmentSuccessResponse {
        try await self.contract.apps.segments.get(appId: self.appId, segmentId: self.segmentId, OneSignalContracts.API.Apps.Segments.Request.GetQuery(includeSegmentDetail: includeSegmentDetail))
    }

    public func update(name: String, description: String? = nil, filters: [OneSignal.FilterExpression]? = nil) async throws(OneSignal.Failure) -> OneSignal.UpdateSegmentSuccessResponse {
        try await self.contract.apps.segments.update(
            appId: self.appId,
            segmentId: self.segmentId,
            OneSignalContracts.API.Apps.Segments.Request.Update(name: name, description: description, filters: filters)
        )
    }

    public func delete() async throws(OneSignal.Failure) -> OneSignal.GenericSuccessBoolResponse { try await self.contract.apps.segments.delete(appId: self.appId, segmentId: self.segmentId) }
}
