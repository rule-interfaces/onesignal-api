public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogEvent: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var actor: OneSignal.AuditLogActor?
        public var appId: String?
        public var context: OneSignal.AuditLogContext?
        public var id: String?
        public var metadata: JSON?
        public var occurredAt: String?
        public var organizationId: String?
        public var targets: [OneSignal.AuditLogTarget]?
        public var version: Int64?

        public init(
            action: String? = nil,
            actor: OneSignal.AuditLogActor? = nil,
            appId: String? = nil,
            context: OneSignal.AuditLogContext? = nil,
            id: String? = nil,
            metadata: JSON? = nil,
            occurredAt: String? = nil,
            organizationId: String? = nil,
            targets: [OneSignal.AuditLogTarget]? = nil,
            version: Int64? = nil
        ) {
            self.action = action
            self.actor = actor
            self.appId = appId
            self.context = context
            self.id = id
            self.metadata = metadata
            self.occurredAt = occurredAt
            self.organizationId = organizationId
            self.targets = targets
            self.version = version
        }
    }
}
