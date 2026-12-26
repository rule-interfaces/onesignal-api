public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAuditLogsSuccessResponse: Hashable, Sendable, JSON.Coded {
        public var auditLogs: [OneSignal.AuditLogEvent]?
        public var hasMore: Bool?
        public var nextCursor: String?

        public init(auditLogs: [OneSignal.AuditLogEvent]? = nil, hasMore: Bool? = nil, nextCursor: String? = nil) {
            self.auditLogs = auditLogs
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
