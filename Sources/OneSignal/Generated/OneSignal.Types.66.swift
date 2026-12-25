public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentData: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var createdAt: String?
        public var updatedAt: String?
        public var appId: String?
        public var readOnly: Bool?
        public var isActive: Bool?

        public init(id: String? = nil, name: String? = nil, createdAt: String? = nil, updatedAt: String? = nil, appId: String? = nil, readOnly: Bool? = nil, isActive: Bool? = nil) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.appId = appId
            self.readOnly = readOnly
            self.isActive = isActive
        }
    }
}
