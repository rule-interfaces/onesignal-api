public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OneSignal.API.Apps.InAppMessages {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SetEnabled: SetEnabled.Interface, Sendable {
        public protocol Interface {
            func replace(
                appId: String,
                inAppMessageId: String,
                _ request: OneSignal.API.Apps.InAppMessages.SetEnabled.Request.Replace
            ) async throws(OneSignal.Failure) -> OneSignal.InAppMessageStatusResponse
        }
    }
}

extension OneSignal.API.Apps.InAppMessages.SetEnabled: HTTP.Interface {}

extension OneSignal.API.Apps.InAppMessages.SetEnabled.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apps"
        \.appId
        "in_app_messages"
        \.inAppMessageId
        "set_enabled"
        HTTP.Body.json(OneSignal.API.Apps.InAppMessages.SetEnabled.Request.Replace.self)
    }
}

extension OneSignal.API.Apps.InAppMessages.SetEnabled {
    public enum Request {}
}

extension OneSignal.API.Apps.InAppMessages.SetEnabled.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}
