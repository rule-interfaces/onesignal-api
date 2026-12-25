public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogActor: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var id: String?
        public var metadata: JSON?
        public var name: String?
        public var type: String?

        public init(email: String? = nil, id: String? = nil, metadata: JSON? = nil, name: String? = nil, type: String? = nil) {
            self.email = email
            self.id = id
            self.metadata = metadata
            self.name = name
            self.type = type
        }
    }
}
