public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InAppMessageListPayload: Hashable, Sendable, JSON.Coded {
        public var items: [OneSignal.InAppMessageListItem]?
        public var limit: Int64?
        public var offset: Int64?
        public var totalCount: Int64?

        public init(items: [OneSignal.InAppMessageListItem]? = nil, limit: Int64? = nil, offset: Int64? = nil, totalCount: Int64? = nil) {
            self.items = items
            self.limit = limit
            self.offset = offset
            self.totalCount = totalCount
        }
    }
}
