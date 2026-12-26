public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateNotificationSuccessResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var externalId: String?
        public var errors: JSON?

        public init(id: String? = nil, externalId: String? = nil, errors: JSON? = nil) {
            self.id = id
            self.externalId = externalId
            self.errors = errors
        }
    }
}
