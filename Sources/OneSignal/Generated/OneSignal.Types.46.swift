public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InAppMessageStatsResponse: Hashable, Sendable, JSON.Coded {
        public var success: Bool?
        public var payload: OneSignal.InAppMessageStatsPayload?

        public init(success: Bool? = nil, payload: OneSignal.InAppMessageStatsPayload? = nil) {
            self.success = success
            self.payload = payload
        }
    }
}
