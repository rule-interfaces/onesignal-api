public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenericSuccessBoolResponse: Hashable, Sendable, JSON.Coded {
        public var success: Bool?

        public init(success: Bool? = nil) {
            self.success = success
        }
    }
}
