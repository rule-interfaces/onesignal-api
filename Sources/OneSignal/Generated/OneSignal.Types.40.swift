public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyEarlyExit: Hashable, Sendable, JSON.Coded {
        public var rules: OneSignal.JourneyEarlyExitRules?
        public var tagOnEarlyExit: [String: String]?

        public init(rules: OneSignal.JourneyEarlyExitRules? = nil, tagOnEarlyExit: [String: String]? = nil) {
            self.rules = rules
            self.tagOnEarlyExit = tagOnEarlyExit
        }
    }
}
