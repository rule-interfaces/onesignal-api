public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InAppMessageIdResponse: Hashable, Sendable, JSON.Coded {
        public var success: Bool?
        public var payload: OneSignal.InAppMessageIdPayload?

        public init(success: Bool? = nil, payload: OneSignal.InAppMessageIdPayload? = nil) {
            self.success = success
            self.payload = payload
        }
    }
}
