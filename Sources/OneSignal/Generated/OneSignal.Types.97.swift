public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogTarget: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var metadata: JSON?
        public var name: String?
        public var type: String?

        public init(id: String? = nil, metadata: JSON? = nil, name: String? = nil, type: String? = nil) {
            self.id = id
            self.metadata = metadata
            self.name = name
            self.type = type
        }
    }
}
