public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyBranchStats: Hashable, Sendable, JSON.Coded {
        public var completed: Int64?

        public init(completed: Int64? = nil) {
            self.completed = completed
        }
    }
}
