public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InAppMessageDetailResponse: Hashable, Sendable, JSON.Coded {
        public var success: Bool?
        public var payload: OneSignal.InAppMessageDetail?

        public init(success: Bool? = nil, payload: OneSignal.InAppMessageDetail? = nil) {
            self.success = success
            self.payload = payload
        }
    }
}
