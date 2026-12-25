public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OneSignal.API.Apps.Users.By {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Identity: Identity.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, aliasLabel: String, aliasId: String) async throws(OneSignal.Failure) -> OneSignal.UserIdentityBody
            func update(
                appId: String,
                aliasLabel: String,
                aliasId: String,
                _ request: OneSignal.API.Apps.Users.By.Identity.Request.Update
            ) async throws(OneSignal.Failure) -> OneSignal.UserIdentityBody
            func delete(appId: String, aliasLabel: String, aliasId: String, aliasLabelToDelete: String) async throws(OneSignal.Failure) -> OneSignal.UserIdentityBody
        }
    }
}

extension OneSignal.API.Apps.Users.By.Identity: HTTP.Interface {}

extension OneSignal.API.Apps.Users.By.Identity.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apps"
        \.appId
        "users/by"
        \.aliasLabel
        \.aliasId
        "identity"
    }
}

extension OneSignal.API.Apps.Users.By.Identity.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apps"
        \.appId
        "users/by"
        \.aliasLabel
        \.aliasId
        "identity"
        HTTP.Body.json(OneSignal.API.Apps.Users.By.Identity.Request.Update.self)
    }
}

extension OneSignal.API.Apps.Users.By.Identity.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apps"
        \.appId
        "users/by"
        \.aliasLabel
        \.aliasId
        "identity"
        \.aliasLabelToDelete
    }
}

extension OneSignal.API.Apps.Users.By.Identity {
    public enum Request {}
}

extension OneSignal.API.Apps.Users.By.Identity.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var identity: [String: String]?

        public init(identity: [String: String]? = nil) {
            self.identity = identity
        }
    }
}
