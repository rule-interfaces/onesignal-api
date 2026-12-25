public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSegmentSuccessResponse: Hashable, Sendable, JSON.Coded {
        public var subscriberCount: Int64?
        public var payload: OneSignal.SegmentDetails?

        public init(subscriberCount: Int64? = nil, payload: OneSignal.SegmentDetails? = nil) {
            self.subscriberCount = subscriberCount
            self.payload = payload
        }
    }
}
