public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OneSignal.API.Apps {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var by: OneSignal.API.Apps.Users.By { get }
            func callAsFunction(appId: String, _ request: OneSignal.API.Apps.Users.RequestValues.CallAsFunction) async throws(OneSignal.Failure) -> OneSignal.User
        }
    }
}

extension OneSignal.API.Apps.Users: HTTP.Interface {}

extension OneSignal.API.Apps.Users.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apps"
        \.appId
        "users"
        HTTP.Body.json(OneSignal.API.Apps.Users.RequestValues.CallAsFunction.self)
    }
}

extension OneSignal.API.Apps.Users {
    public enum RequestValues {}
}

extension OneSignal.API.Apps.Users.RequestValues {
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
