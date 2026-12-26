public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OneSignal_Types

extension OneSignalContracts.API.Apps.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct By: By.Interface, Sendable {
        public protocol Interface {
            var identity: OneSignalContracts.API.Apps.Users.By.Identity { get }
            func get(appId: String, aliasLabel: String, aliasId: String) async throws(OneSignal.Failure) -> OneSignal.User
            func update(appId: String, aliasLabel: String, aliasId: String, _ request: OneSignalContracts.API.Apps.Users.By.Request.Update) async throws(OneSignal.Failure) -> OneSignal.PropertiesBody
            func delete(appId: String, aliasLabel: String, aliasId: String) async throws(OneSignal.Failure)
            func subscriptions(
                appId: String,
                aliasLabel: String,
                aliasId: String,
                _ request: OneSignalContracts.API.Apps.Users.By.Request.Subscriptions
            ) async throws(OneSignal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, OneSignal.SubscriptionBody>
        }
    }
}

extension OneSignalContracts.API.Apps.Users.By: HTTP.Interface {}

extension OneSignalContracts.API.Apps.Users.By.Get: HTTP.Operation {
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

extension OneSignalContracts.API.Apps.Users.By.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apps"
        \.appId
        "users/by"
        \.aliasLabel
        \.aliasId
        HTTP.Body.json(OneSignalContracts.API.Apps.Users.By.Request.Update.self)
    }
}

extension OneSignalContracts.API.Apps.Users.By.Delete: HTTP.Acknowledged {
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

extension OneSignalContracts.API.Apps.Users.By.Subscriptions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apps"
        \.appId
        "users/by"
        \.aliasLabel
        \.aliasId
        "subscriptions"
        HTTP.Body.json(OneSignalContracts.API.Apps.Users.By.Request.Subscriptions.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<OneSignal.SubscriptionBody.Codec>>, OneSignal.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(OneSignal.SubscriptionBody.coder)), or: OneSignal.Failure.refusal)
    }
}

extension OneSignalContracts.API.Apps.Users.By {
    public enum Request {}
}

extension OneSignalContracts.API.Apps.Users.By.Request {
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

extension OneSignalContracts.API.Apps.Users.By.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscriptions: Hashable, Sendable, JSON.Coded {
        public var subscription: OneSignal.Subscription?

        public init(subscription: OneSignal.Subscription? = nil) {
            self.subscription = subscription
        }
    }
}
