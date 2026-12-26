public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OneSignal_Types

extension OneSignalContracts.API.Apps.InAppMessages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SetEnabled: SetEnabled.Interface, Sendable {
        public protocol Interface {
            func replace(
                appId: String,
                inAppMessageId: String,
                _ request: OneSignalContracts.API.Apps.InAppMessages.SetEnabled.Request.Replace
            ) async throws(OneSignal.Failure) -> OneSignal.InAppMessageStatusResponse
        }
    }
}

extension OneSignalContracts.API.Apps.InAppMessages.SetEnabled: HTTP.Interface {}

extension OneSignalContracts.API.Apps.InAppMessages.SetEnabled.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apps"
        \.appId
        "in_app_messages"
        \.inAppMessageId
        "set_enabled"
        HTTP.Body.json(OneSignalContracts.API.Apps.InAppMessages.SetEnabled.Request.Replace.self)
    }
}

extension OneSignalContracts.API.Apps.InAppMessages.SetEnabled {
    public enum Request {}
}

extension OneSignalContracts.API.Apps.InAppMessages.SetEnabled.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}
