public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyBranch: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var condition: OneSignal.JourneyCondition?
        public var weight: Double?
        public var nodes: [OneSignal.JourneyNode]?

        public init(id: String? = nil, condition: OneSignal.JourneyCondition? = nil, weight: Double? = nil, nodes: [OneSignal.JourneyNode]? = nil) {
            self.id = id
            self.condition = condition
            self.weight = weight
            self.nodes = nodes
        }
    }
}
