public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var properties: OneSignal.PropertiesObject?
        public var identity: [String: String]?
        public var subscriptions: [OneSignal.Subscription]?

        public init(properties: OneSignal.PropertiesObject? = nil, identity: [String: String]? = nil, subscriptions: [OneSignal.Subscription]? = nil) {
            self.properties = properties
            self.identity = identity
            self.subscriptions = subscriptions
        }
    }
}
