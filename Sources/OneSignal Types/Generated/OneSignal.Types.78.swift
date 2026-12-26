public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyEarlyExitRules: Hashable, Sendable, JSON.Coded {
        public var onSegment: OneSignal.JourneyEarlyExitRulesOnSegment?
        public var whenNotInAudience: Bool?
        public var onSession: Bool?
        public var onEvent: OneSignal.JourneyEarlyExitRulesOnEvent?

        public init(onSegment: OneSignal.JourneyEarlyExitRulesOnSegment? = nil, whenNotInAudience: Bool? = nil, onSession: Bool? = nil, onEvent: OneSignal.JourneyEarlyExitRulesOnEvent? = nil) {
            self.onSegment = onSegment
            self.whenNotInAudience = whenNotInAudience
            self.onSession = onSession
            self.onEvent = onEvent
        }
    }
}
