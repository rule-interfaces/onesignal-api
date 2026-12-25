public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyTimeWindow: Hashable, Sendable, JSON.Coded {
        public var start: OneSignal.JourneyTimeWindow.Start?
        public var end: OneSignal.JourneyTimeWindow.End?
        public var dayOfWeek: Int64?

        public init(start: OneSignal.JourneyTimeWindow.Start? = nil, end: OneSignal.JourneyTimeWindow.End? = nil, dayOfWeek: Int64? = nil) {
            self.start = start
            self.end = end
            self.dayOfWeek = dayOfWeek
        }
    }
}

extension OneSignal.JourneyTimeWindow {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Start: Hashable, Sendable, JSON.Coded {
        public var hour: Int64?
        public var minute: Int64?

        public init(hour: Int64? = nil, minute: Int64? = nil) {
            self.hour = hour
            self.minute = minute
        }
    }
}

extension OneSignal.JourneyTimeWindow {
    @Coded(keys: .snake, nulls: .omitted)
    public struct End: Hashable, Sendable, JSON.Coded {
        public var hour: Int64?
        public var minute: Int64?

        public init(hour: Int64? = nil, minute: Int64? = nil) {
            self.hour = hour
            self.minute = minute
        }
    }
}
