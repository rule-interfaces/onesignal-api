public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserIdentityBody: Hashable, Sendable, JSON.Coded {
        public var identity: [String: String]?

        public init(identity: [String: String]? = nil) {
            self.identity = identity
        }
    }
}
