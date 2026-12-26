public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InAppMessageDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var success: Bool?
        public var payload: OneSignal.GenericSuccessBoolResponse?

        public init(success: Bool? = nil, payload: OneSignal.GenericSuccessBoolResponse? = nil) {
            self.success = success
            self.payload = payload
        }
    }
}
