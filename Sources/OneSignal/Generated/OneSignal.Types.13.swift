public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSegmentsSuccessResponse: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?
        public var offset: Int64?
        public var limit: Int64?
        public var segments: [OneSignal.SegmentData]?

        public init(totalCount: Int64? = nil, offset: Int64? = nil, limit: Int64? = nil, segments: [OneSignal.SegmentData]? = nil) {
            self.totalCount = totalCount
            self.offset = offset
            self.limit = limit
            self.segments = segments
        }
    }
}
