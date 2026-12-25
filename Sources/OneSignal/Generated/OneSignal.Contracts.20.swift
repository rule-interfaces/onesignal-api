public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension OneSignal.API.Apps {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notifications: Notifications.Interface, Sendable {
        public protocol Interface {
            func unsubscribe(
                appId: String,
                notificationId: String,
                _ query: OneSignal.API.Apps.Notifications.Request.UnsubscribeQuery
            ) async throws(OneSignal.Failure) -> OneSignal.GenericSuccessBoolResponse
        }
    }
}

extension OneSignal.API.Apps.Notifications: HTTP.Interface {}

extension OneSignal.API.Apps.Notifications.Unsubscribe: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apps"
        \.appId
        "notifications"
        \.notificationId
        "unsubscribe"
        HTTP.Query.form(OneSignal.API.Apps.Notifications.Request.UnsubscribeQuery.self)
    }
}

extension OneSignal.API.Apps.Notifications {
    public enum Request {}
}

extension OneSignal.API.Apps.Notifications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UnsubscribeQuery: Hashable, Sendable, Form.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}
