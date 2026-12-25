public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyWaitUntilExpiration: Hashable, Sendable, JSON.Coded {
        public var durationSeconds: Int64?
        public var exits: Bool?

        public init(durationSeconds: Int64? = nil, exits: Bool? = nil) {
            self.durationSeconds = durationSeconds
            self.exits = exits
        }
    }
}
