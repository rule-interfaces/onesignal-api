public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OneSignal_Types

extension OneSignalContracts.API.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SubscriptionsByToken: SubscriptionsByToken.Interface, Sendable {
        public protocol Interface {
            func update(appId: String, tokenType: String, token: String, _ request: OneSignalContracts.API.Apps.SubscriptionsByToken.Request.Update) async throws(OneSignal.Failure) -> JSON
        }
    }
}

extension OneSignalContracts.API.Apps.SubscriptionsByToken: HTTP.Interface {}

extension OneSignalContracts.API.Apps.SubscriptionsByToken.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apps"
        \.appId
        "subscriptions_by_token"
        \.tokenType
        \.token
        HTTP.Body.json(OneSignalContracts.API.Apps.SubscriptionsByToken.Request.Update.self)
    }
}

extension OneSignalContracts.API.Apps.SubscriptionsByToken {
    public enum Request {}
}

extension OneSignalContracts.API.Apps.SubscriptionsByToken.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var subscription: OneSignal.Subscription?

        public init(subscription: OneSignal.Subscription? = nil) {
            self.subscription = subscription
        }
    }
}
