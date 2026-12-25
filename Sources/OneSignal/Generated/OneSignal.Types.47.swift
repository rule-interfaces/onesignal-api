public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InAppMessageListResponse: Hashable, Sendable, JSON.Coded {
        public var success: Bool?
        public var payload: OneSignal.InAppMessageListPayload?

        public init(success: Bool? = nil, payload: OneSignal.InAppMessageListPayload? = nil) {
            self.success = success
            self.payload = payload
        }
    }
}
