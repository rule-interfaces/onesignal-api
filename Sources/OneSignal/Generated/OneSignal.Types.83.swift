public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InAppMessageIdPayload: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}
