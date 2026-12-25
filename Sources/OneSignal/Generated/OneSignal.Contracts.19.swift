public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OneSignal.API.Apps {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SubscriptionsByToken: SubscriptionsByToken.Interface, Sendable {
        public protocol Interface {
            func update(appId: String, tokenType: String, token: String, _ request: OneSignal.API.Apps.SubscriptionsByToken.Request.Update) async throws(OneSignal.Failure) -> JSON
        }
    }
}

extension OneSignal.API.Apps.SubscriptionsByToken: HTTP.Interface {}

extension OneSignal.API.Apps.SubscriptionsByToken.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apps"
        \.appId
        "subscriptions_by_token"
        \.tokenType
        \.token
        HTTP.Body.json(OneSignal.API.Apps.SubscriptionsByToken.Request.Update.self)
    }
}

extension OneSignal.API.Apps.SubscriptionsByToken {
    public enum Request {}
}

extension OneSignal.API.Apps.SubscriptionsByToken.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var subscription: OneSignal.Subscription?

        public init(subscription: OneSignal.Subscription? = nil) {
            self.subscription = subscription
        }
    }
}
