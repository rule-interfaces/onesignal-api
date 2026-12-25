public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DuplicateJourneyOverrides: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var audience: OneSignal.JourneyAudience?
        public var earlyExit: OneSignal.JourneyEarlyExit?
        public var reentryRules: OneSignal.JourneyReentryRules?
        public var schedule: OneSignal.JourneySchedule?
        public var nodes: [OneSignal.JourneyNode]?

        public init(
            name: String? = nil,
            description: String? = nil,
            audience: OneSignal.JourneyAudience? = nil,
            earlyExit: OneSignal.JourneyEarlyExit? = nil,
            reentryRules: OneSignal.JourneyReentryRules? = nil,
            schedule: OneSignal.JourneySchedule? = nil,
            nodes: [OneSignal.JourneyNode]? = nil
        ) {
            self.name = name
            self.description = description
            self.audience = audience
            self.earlyExit = earlyExit
            self.reentryRules = reentryRules
            self.schedule = schedule
            self.nodes = nodes
        }
    }
}
