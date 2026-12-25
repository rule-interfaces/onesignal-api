public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyListResponse: Hashable, Sendable, JSON.Coded {
        public var journeys: [OneSignal.JourneyListItem]?
        public var hasMore: Bool?
        public var nextCursor: String?

        public init(journeys: [OneSignal.JourneyListItem]? = nil, hasMore: Bool? = nil, nextCursor: String? = nil) {
            self.journeys = journeys
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
