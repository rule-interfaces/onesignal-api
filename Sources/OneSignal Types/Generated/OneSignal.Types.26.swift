public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PropertiesObject: Hashable, Sendable, JSON.Coded {
        public var tags: JSON?
        public var language: String?
        public var timezoneId: String?
        public var lat: Double?
        public var long: Double?
        public var country: String?
        public var firstActive: Int64?
        public var lastActive: Int64?
        public var amountSpent: Double?
        public var purchases: [OneSignal.Purchase]?
        public var ip: String?

        public init(
            tags: JSON? = nil,
            language: String? = nil,
            timezoneId: String? = nil,
            lat: Double? = nil,
            long: Double? = nil,
            country: String? = nil,
            firstActive: Int64? = nil,
            lastActive: Int64? = nil,
            amountSpent: Double? = nil,
            purchases: [OneSignal.Purchase]? = nil,
            ip: String? = nil
        ) {
            self.tags = tags
            self.language = language
            self.timezoneId = timezoneId
            self.lat = lat
            self.long = long
            self.country = country
            self.firstActive = firstActive
            self.lastActive = lastActive
            self.amountSpent = amountSpent
            self.purchases = purchases
            self.ip = ip
        }
    }
}
