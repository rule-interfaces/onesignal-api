public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSegmentSuccessResponse: Hashable, Sendable, JSON.Coded {
        public var success: Bool?
        public var id: String?

        public init(success: Bool? = nil, id: String? = nil) {
            self.success = success
            self.id = id
        }
    }
}
