public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneySchedule: Hashable, Sendable, JSON.Coded {
        public var startAt: String?
        public var stopAt: String?
        public var error: String?

        public init(startAt: String? = nil, stopAt: String? = nil, error: String? = nil) {
            self.startAt = startAt
            self.stopAt = stopAt
            self.error = error
        }
    }
}
