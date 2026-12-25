public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationSlice: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?
        public var offset: Int64?
        public var limit: Int64?
        public var timeOffset: String?
        public var nextTimeOffset: String?
        public var notifications: [OneSignal.NotificationWithMeta]?

        public init(
            totalCount: Int64? = nil,
            offset: Int64? = nil,
            limit: Int64? = nil,
            timeOffset: String? = nil,
            nextTimeOffset: String? = nil,
            notifications: [OneSignal.NotificationWithMeta]? = nil
        ) {
            self.totalCount = totalCount
            self.offset = offset
            self.limit = limit
            self.timeOffset = timeOffset
            self.nextTimeOffset = nextTimeOffset
            self.notifications = notifications
        }
    }
}
