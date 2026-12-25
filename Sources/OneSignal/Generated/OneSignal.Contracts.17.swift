public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OneSignal.API.Apps.Subscriptions {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Owner: Owner.Interface, Sendable {
        public protocol Interface {
            func update(appId: String, subscriptionId: String, _ request: OneSignal.API.Apps.Subscriptions.Owner.Request.Update) async throws(OneSignal.Failure) -> OneSignal.UserIdentityBody
        }
    }
}

extension OneSignal.API.Apps.Subscriptions.Owner: HTTP.Interface {}

extension OneSignal.API.Apps.Subscriptions.Owner.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apps"
        \.appId
        "subscriptions"
        \.subscriptionId
        "owner"
        HTTP.Body.json(OneSignal.API.Apps.Subscriptions.Owner.Request.Update.self)
    }
}

extension OneSignal.API.Apps.Subscriptions.Owner {
    public enum Request {}
}

extension OneSignal.API.Apps.Subscriptions.Owner.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var identity: [String: String]?

        public init(identity: [String: String]? = nil) {
            self.identity = identity
        }
    }
}
