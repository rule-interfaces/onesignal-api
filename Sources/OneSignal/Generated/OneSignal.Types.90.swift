public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyEarlyExitRulesOnSegment: Hashable, Sendable, JSON.Coded {
        public var includedSegmentIds: [String]?
        public var excludedSegmentIds: [String]?

        public init(includedSegmentIds: [String]? = nil, excludedSegmentIds: [String]? = nil) {
            self.includedSegmentIds = includedSegmentIds
            self.excludedSegmentIds = excludedSegmentIds
        }
    }
}
