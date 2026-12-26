public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EstimateNotificationRecipientsSuccessResponse: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var uncappedCount: Int64?
        public var capApplied: Bool?
        public var mobileSuppressed: Bool?
        public var mobileExcludedCount: Int64?

        public init(count: Int64? = nil, uncappedCount: Int64? = nil, capApplied: Bool? = nil, mobileSuppressed: Bool? = nil, mobileExcludedCount: Int64? = nil) {
            self.count = count
            self.uncappedCount = uncappedCount
            self.capApplied = capApplied
            self.mobileSuppressed = mobileSuppressed
            self.mobileExcludedCount = mobileExcludedCount
        }
    }
}
