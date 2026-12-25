public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InAppMessageStatsPayload: Hashable, Sendable, JSON.Coded {
        public var stats: [OneSignal.InAppMessageStatsRow]?

        public init(stats: [OneSignal.InAppMessageStatsRow]? = nil) {
            self.stats = stats
        }
    }
}
