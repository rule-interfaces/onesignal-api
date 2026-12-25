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

extension OneSignal.API.Apps {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InAppMessages: InAppMessages.Interface, Sendable {
        public protocol Interface {
            var setEnabled: OneSignal.API.Apps.InAppMessages.SetEnabled { get }
            var stats: OneSignal.API.Apps.InAppMessages.Stats { get }
            func get(appId: String, _ query: OneSignal.API.Apps.InAppMessages.Request.GetAppIdQueryQuery) async throws(OneSignal.Failure) -> OneSignal.InAppMessageListResponse
            func create(appId: String, _ request: OneSignal.API.Apps.InAppMessages.Request.Create) async throws(OneSignal.Failure) -> OneSignal.InAppMessageIdResponse
            func get(appId: String, inAppMessageId: String) async throws(OneSignal.Failure) -> OneSignal.InAppMessageDetailResponse
            func replace(appId: String, inAppMessageId: String, _ request: OneSignal.API.Apps.InAppMessages.Request.Replace) async throws(OneSignal.Failure) -> OneSignal.InAppMessageIdResponse
            func delete(appId: String, inAppMessageId: String) async throws(OneSignal.Failure) -> OneSignal.InAppMessageDeleteResponse
        }
    }
}

extension OneSignal.API.Apps.InAppMessages: HTTP.Interface {}

extension OneSignal.API.Apps.InAppMessages.GetAppIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apps"
        \.appId
        "in_app_messages"
        HTTP.Query.form(OneSignal.API.Apps.InAppMessages.Request.GetAppIdQueryQuery.self)
    }
}

extension OneSignal.API.Apps.InAppMessages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apps"
        \.appId
        "in_app_messages"
        HTTP.Body.json(OneSignal.API.Apps.InAppMessages.Request.Create.self)
    }
}

extension OneSignal.API.Apps.InAppMessages.GetAppIdInAppMessageId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apps"
        \.appId
        "in_app_messages"
        \.inAppMessageId
    }
}

extension OneSignal.API.Apps.InAppMessages.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apps"
        \.appId
        "in_app_messages"
        \.inAppMessageId
        HTTP.Body.json(OneSignal.API.Apps.InAppMessages.Request.Replace.self)
    }
}

extension OneSignal.API.Apps.InAppMessages.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apps"
        \.appId
        "in_app_messages"
        \.inAppMessageId
    }
}

extension OneSignal.API.Apps.InAppMessages {
    public enum Request {}
}

extension OneSignal.API.Apps.InAppMessages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAppIdQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}

extension OneSignal.API.Apps.InAppMessages.Request {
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

extension OneSignal.API.Apps.InAppMessages.Request {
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
