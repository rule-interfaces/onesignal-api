public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionBody: Hashable, Sendable, JSON.Coded {
        public var subscription: OneSignal.Subscription?

        public init(subscription: OneSignal.Subscription? = nil) {
            self.subscription = subscription
        }
    }
}
