public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailMetrics: Hashable, Sendable, JSON.Coded {
        public var sent: Int64?
        public var delivered: Int64?
        public var opened: Int64?
        public var clicked: Int64?
        public var uniqueOpened: Int64?
        public var uniqueClicked: Int64?
        public var failed: Int64?
        public var bounced: Int64?
        public var complained: Int64?

        public init(
            sent: Int64? = nil,
            delivered: Int64? = nil,
            opened: Int64? = nil,
            clicked: Int64? = nil,
            uniqueOpened: Int64? = nil,
            uniqueClicked: Int64? = nil,
            failed: Int64? = nil,
            bounced: Int64? = nil,
            complained: Int64? = nil
        ) {
            self.sent = sent
            self.delivered = delivered
            self.opened = opened
            self.clicked = clicked
            self.uniqueOpened = uniqueOpened
            self.uniqueClicked = uniqueClicked
            self.failed = failed
            self.bounced = bounced
            self.complained = complained
        }
    }
}
