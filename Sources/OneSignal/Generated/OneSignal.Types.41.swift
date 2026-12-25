public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyReentryRules: Hashable, Sendable, JSON.Coded {
        public var durationSeconds: Int64?

        public init(durationSeconds: Int64? = nil) {
            self.durationSeconds = durationSeconds
        }
    }
}
