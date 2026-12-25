public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OneSignal.API.Apps.Users {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct By: By.Interface, Sendable {
        public protocol Interface {
            var identity: OneSignal.API.Apps.Users.By.Identity { get }
            func get(appId: String, aliasLabel: String, aliasId: String) async throws(OneSignal.Failure) -> OneSignal.User
            func update(appId: String, aliasLabel: String, aliasId: String, _ request: OneSignal.API.Apps.Users.By.Request.Update) async throws(OneSignal.Failure) -> OneSignal.PropertiesBody
            func delete(appId: String, aliasLabel: String, aliasId: String) async throws(OneSignal.Failure)
            func subscriptions(
                appId: String,
                aliasLabel: String,
                aliasId: String,
                _ request: OneSignal.API.Apps.Users.By.Request.Subscriptions
            ) async throws(OneSignal.Failure) -> OneSignal.SubscriptionBody
        }
    }
}

extension OneSignal.API.Apps.Users.By: HTTP.Interface {}

extension OneSignal.API.Apps.Users.By.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apps"
        \.appId
        "users/by"
        \.aliasLabel
        \.aliasId
    }
}

extension OneSignal.API.Apps.Users.By.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apps"
        \.appId
        "users/by"
        \.aliasLabel
        \.aliasId
        HTTP.Body.json(OneSignal.API.Apps.Users.By.Request.Update.self)
    }
}

extension OneSignal.API.Apps.Users.By.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apps"
        \.appId
        "users/by"
        \.aliasLabel
        \.aliasId
    }
}

extension OneSignal.API.Apps.Users.By.Subscriptions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apps"
        \.appId
        "users/by"
        \.aliasLabel
        \.aliasId
        "subscriptions"
        HTTP.Body.json(OneSignal.API.Apps.Users.By.Request.Subscriptions.self)
    }
}

extension OneSignal.API.Apps.Users.By {
    public enum Request {}
}

extension OneSignal.API.Apps.Users.By.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var properties: OneSignal.PropertiesObject?
        public var refreshDeviceMetadata: Bool?
        public var deltas: OneSignal.PropertiesDeltas?

        public init(properties: OneSignal.PropertiesObject? = nil, refreshDeviceMetadata: Bool? = nil, deltas: OneSignal.PropertiesDeltas? = nil) {
            self.properties = properties
            self.refreshDeviceMetadata = refreshDeviceMetadata
            self.deltas = deltas
        }
    }
}

extension OneSignal.API.Apps.Users.By.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscriptions: Hashable, Sendable, JSON.Coded {
        public var subscription: OneSignal.Subscription?

        public init(subscription: OneSignal.Subscription? = nil) {
            self.subscription = subscription
        }
    }
}
