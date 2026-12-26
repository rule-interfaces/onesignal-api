public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OneSignal_Types

extension OneSignalContracts.API.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var by: OneSignalContracts.API.Apps.Users.By { get }
            func callAsFunction(
                appId: String,
                _ request: OneSignalContracts.API.Apps.Users.RequestValues.CallAsFunction
            ) async throws(OneSignal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, OneSignal.User>
        }
    }
}

extension OneSignalContracts.API.Apps.Users: HTTP.Interface {}

extension OneSignalContracts.API.Apps.Users.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apps"
        \.appId
        "users"
        HTTP.Body.json(OneSignalContracts.API.Apps.Users.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<OneSignal.User.Codec>>, OneSignal.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(OneSignal.User.coder)), or: OneSignal.Failure.refusal)
    }
}

extension OneSignalContracts.API.Apps.Users {
    public enum RequestValues {}
}

extension OneSignalContracts.API.Apps.Users.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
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
