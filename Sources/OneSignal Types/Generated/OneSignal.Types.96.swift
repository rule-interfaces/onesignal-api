public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogContext: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var ip: String?
        public var metadata: JSON?
        public var userAgent: String?

        public init(country: String? = nil, ip: String? = nil, metadata: JSON? = nil, userAgent: String? = nil) {
            self.country = country
            self.ip = ip
            self.metadata = metadata
            self.userAgent = userAgent
        }
    }
}
