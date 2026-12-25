public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateInAppMessageInput: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var displayDuration: Int64
        public var html: String
        public var startTime: String?
        public var endTime: String?
        public var triggers: [OneSignal.InAppMessageTriggerSet]?
        public var redisplayDelay: Int64?
        public var redisplayLimit: Int64?
        public var includedSegmentIds: [String]?
        public var excludedSegmentIds: [String]?

        public init(
            name: String,
            displayDuration: Int64,
            html: String,
            startTime: String? = nil,
            endTime: String? = nil,
            triggers: [OneSignal.InAppMessageTriggerSet]? = nil,
            redisplayDelay: Int64? = nil,
            redisplayLimit: Int64? = nil,
            includedSegmentIds: [String]? = nil,
            excludedSegmentIds: [String]? = nil
        ) {
            self.name = name
            self.displayDuration = displayDuration
            self.html = html
            self.startTime = startTime
            self.endTime = endTime
            self.triggers = triggers
            self.redisplayDelay = redisplayDelay
            self.redisplayLimit = redisplayLimit
            self.includedSegmentIds = includedSegmentIds
            self.excludedSegmentIds = excludedSegmentIds
        }
    }
}
