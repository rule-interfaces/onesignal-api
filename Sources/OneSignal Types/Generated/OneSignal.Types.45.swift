public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InAppMessageStatusResponse: Hashable, Sendable, JSON.Coded {
        public var success: Bool?
        public var payload: OneSignal.InAppMessageStatusPayload?

        public init(success: Bool? = nil, payload: OneSignal.InAppMessageStatusPayload? = nil) {
            self.success = success
            self.payload = payload
        }
    }
}
