public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OneSignal.API.Apps {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            var user: OneSignal.API.Apps.Subscriptions.User { get }
            var owner: OneSignal.API.Apps.Subscriptions.Owner { get }
            func update(appId: String, subscriptionId: String, _ request: OneSignal.API.Apps.Subscriptions.Request.Update) async throws(OneSignal.Failure)
            func delete(appId: String, subscriptionId: String) async throws(OneSignal.Failure)
        }
    }
}

extension OneSignal.API.Apps.Subscriptions: HTTP.Interface {}

extension OneSignal.API.Apps.Subscriptions.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apps"
        \.appId
        "subscriptions"
        \.subscriptionId
        HTTP.Body.json(OneSignal.API.Apps.Subscriptions.Request.Update.self)
    }
}

extension OneSignal.API.Apps.Subscriptions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apps"
        \.appId
        "subscriptions"
        \.subscriptionId
    }
}

extension OneSignal.API.Apps.Subscriptions {
    public enum Request {}
}

extension OneSignal.API.Apps.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var subscription: OneSignal.Subscription?

        public init(subscription: OneSignal.Subscription? = nil) {
            self.subscription = subscription
        }
    }
}
