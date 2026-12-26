public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OneSignal_Types

extension OneSignalContracts.API.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            var user: OneSignalContracts.API.Apps.Subscriptions.User { get }
            var owner: OneSignalContracts.API.Apps.Subscriptions.Owner { get }
            func update(appId: String, subscriptionId: String, _ request: OneSignalContracts.API.Apps.Subscriptions.Request.Update) async throws(OneSignal.Failure)
            func delete(appId: String, subscriptionId: String) async throws(OneSignal.Failure)
        }
    }
}

extension OneSignalContracts.API.Apps.Subscriptions: HTTP.Interface {}

extension OneSignalContracts.API.Apps.Subscriptions.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apps"
        \.appId
        "subscriptions"
        \.subscriptionId
        HTTP.Body.json(OneSignalContracts.API.Apps.Subscriptions.Request.Update.self)
    }
}

extension OneSignalContracts.API.Apps.Subscriptions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apps"
        \.appId
        "subscriptions"
        \.subscriptionId
    }
}

extension OneSignalContracts.API.Apps.Subscriptions {
    public enum Request {}
}

extension OneSignalContracts.API.Apps.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var subscription: OneSignal.Subscription?

        public init(subscription: OneSignal.Subscription? = nil) {
            self.subscription = subscription
        }
    }
}
