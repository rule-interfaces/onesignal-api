public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutcomesData: Hashable, Sendable, JSON.Coded {
        public var outcomes: [OneSignal.OutcomeData]?

        public init(outcomes: [OneSignal.OutcomeData]? = nil) {
            self.outcomes = outcomes
        }
    }
}
