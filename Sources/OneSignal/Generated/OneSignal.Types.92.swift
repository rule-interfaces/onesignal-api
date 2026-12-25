public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InAppMessageStatsRow: Hashable, Sendable, JSON.Coded {
        public var pageName: String?
        public var elementName: String?
        public var impressions: Int64?
        public var clicks: Int64?

        public init(pageName: String? = nil, elementName: String? = nil, impressions: Int64? = nil, clicks: Int64? = nil) {
            self.pageName = pageName
            self.elementName = elementName
            self.impressions = impressions
            self.clicks = clicks
        }
    }
}
