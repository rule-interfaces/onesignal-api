public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OneSignal.API.Apps.Subscriptions.User {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Identity: Identity.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, subscriptionId: String) async throws(OneSignal.Failure) -> OneSignal.UserIdentityBody
            func update(appId: String, subscriptionId: String, _ request: OneSignal.API.Apps.Subscriptions.User.Identity.Request.Update) async throws(OneSignal.Failure) -> OneSignal.UserIdentityBody
        }
    }
}

extension OneSignal.API.Apps.Subscriptions.User.Identity: HTTP.Interface {}

extension OneSignal.API.Apps.Subscriptions.User.Identity.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apps"
        \.appId
        "subscriptions"
        \.subscriptionId
        "user/identity"
    }
}

extension OneSignal.API.Apps.Subscriptions.User.Identity.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apps"
        \.appId
        "subscriptions"
        \.subscriptionId
        "user/identity"
        HTTP.Body.json(OneSignal.API.Apps.Subscriptions.User.Identity.Request.Update.self)
    }
}

extension OneSignal.API.Apps.Subscriptions.User.Identity {
    public enum Request {}
}

extension OneSignal.API.Apps.Subscriptions.User.Identity.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var identity: [String: String]?

        public init(identity: [String: String]? = nil) {
            self.identity = identity
        }
    }
}
