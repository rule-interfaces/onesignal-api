public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var key: String?
        public var value: String?
        public var hoursAgo: String?
        public var radius: Double?
        public var lat: Double?
        public var long: Double?
        public var relation: String?

        public init(field: String? = nil, key: String? = nil, value: String? = nil, hoursAgo: String? = nil, radius: Double? = nil, lat: Double? = nil, long: Double? = nil, relation: String? = nil) {
            self.field = field
            self.key = key
            self.value = value
            self.hoursAgo = hoursAgo
            self.radius = radius
            self.lat = lat
            self.long = long
            self.relation = relation
        }
    }
}
