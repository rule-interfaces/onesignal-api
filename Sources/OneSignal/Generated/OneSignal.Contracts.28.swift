public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OneSignal_Types

extension OneSignalContracts.API.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InAppMessages: InAppMessages.Interface, Sendable {
        public protocol Interface {
            var setEnabled: OneSignalContracts.API.Apps.InAppMessages.SetEnabled { get }
            var stats: OneSignalContracts.API.Apps.InAppMessages.Stats { get }
            func get(appId: String, _ query: OneSignalContracts.API.Apps.InAppMessages.Request.GetAppIdQuery) async throws(OneSignal.Failure) -> OneSignal.InAppMessageListResponse
            func create(appId: String, _ request: OneSignalContracts.API.Apps.InAppMessages.Request.Create) async throws(OneSignal.Failure) -> OneSignal.InAppMessageIdResponse
            func get(appId: String, inAppMessageId: String) async throws(OneSignal.Failure) -> OneSignal.InAppMessageDetailResponse
            func replace(
                appId: String,
                inAppMessageId: String,
                _ request: OneSignalContracts.API.Apps.InAppMessages.Request.Replace
            ) async throws(OneSignal.Failure) -> OneSignal.InAppMessageIdResponse
            func delete(appId: String, inAppMessageId: String) async throws(OneSignal.Failure) -> OneSignal.InAppMessageDeleteResponse
        }
    }
}

extension OneSignalContracts.API.Apps.InAppMessages: HTTP.Interface {}

extension OneSignalContracts.API.Apps.InAppMessages.GetAppIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apps"
        \.appId
        "in_app_messages"
        HTTP.Query.form(OneSignalContracts.API.Apps.InAppMessages.Request.GetAppIdQuery.self)
    }
}

extension OneSignalContracts.API.Apps.InAppMessages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apps"
        \.appId
        "in_app_messages"
        HTTP.Body.json(OneSignalContracts.API.Apps.InAppMessages.Request.Create.self)
    }
}

extension OneSignalContracts.API.Apps.InAppMessages.GetAppIdInAppMessageId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apps"
        \.appId
        "in_app_messages"
        \.inAppMessageId
    }
}

extension OneSignalContracts.API.Apps.InAppMessages.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apps"
        \.appId
        "in_app_messages"
        \.inAppMessageId
        HTTP.Body.json(OneSignalContracts.API.Apps.InAppMessages.Request.Replace.self)
    }
}

extension OneSignalContracts.API.Apps.InAppMessages.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apps"
        \.appId
        "in_app_messages"
        \.inAppMessageId
    }
}

extension OneSignalContracts.API.Apps.InAppMessages {
    public enum Request {}
}

extension OneSignalContracts.API.Apps.InAppMessages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAppIdQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}

extension OneSignalContracts.API.Apps.InAppMessages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var isDraft: Bool
        public var inAppMessage: OneSignal.CreateInAppMessageInput

        public init(isDraft: Bool, inAppMessage: OneSignal.CreateInAppMessageInput) {
            self.isDraft = isDraft
            self.inAppMessage = inAppMessage
        }
    }
}

extension OneSignalContracts.API.Apps.InAppMessages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var isDraft: Bool
        public var inAppMessage: OneSignal.UpdateInAppMessageInput

        public init(isDraft: Bool, inAppMessage: OneSignal.UpdateInAppMessageInput) {
            self.isDraft = isDraft
            self.inAppMessage = inAppMessage
        }
    }
}
