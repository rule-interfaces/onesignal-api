public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension OneSignal.API.Apps.InAppMessages {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, inAppMessageId: String, _ query: OneSignal.API.Apps.InAppMessages.Stats.Request.GetQuery) async throws(OneSignal.Failure) -> OneSignal.InAppMessageStatsResponse
        }
    }
}

extension OneSignal.API.Apps.InAppMessages.Stats: HTTP.Interface {}

extension OneSignal.API.Apps.InAppMessages.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apps"
        \.appId
        "in_app_messages"
        \.inAppMessageId
        "stats"
        HTTP.Query.form(OneSignal.API.Apps.InAppMessages.Stats.Request.GetQuery.self)
    }
}

extension OneSignal.API.Apps.InAppMessages.Stats {
    public enum Request {}
}

extension OneSignal.API.Apps.InAppMessages.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var groupBy: OneSignal.Joined<OneSignal.API.Apps.InAppMessages.Stats.Request.GetQuery.GroupBy>?
        public var clickType: OneSignal.API.Apps.InAppMessages.Stats.Request.GetQuery.ClickType?
        public var pageNames: OneSignal.Joined<String>?
        public var elementNames: OneSignal.Joined<String>?
        public var showDeletedPages: Bool?
        public var showDeletedElements: Bool?

        public init(
            groupBy: OneSignal.Joined<OneSignal.API.Apps.InAppMessages.Stats.Request.GetQuery.GroupBy>? = nil,
            clickType: OneSignal.API.Apps.InAppMessages.Stats.Request.GetQuery.ClickType? = nil,
            pageNames: OneSignal.Joined<String>? = nil,
            elementNames: OneSignal.Joined<String>? = nil,
            showDeletedPages: Bool? = nil,
            showDeletedElements: Bool? = nil
        ) {
            self.groupBy = groupBy
            self.clickType = clickType
            self.pageNames = pageNames
            self.elementNames = elementNames
            self.showDeletedPages = showDeletedPages
            self.showDeletedElements = showDeletedElements
        }
    }
}

extension OneSignal.API.Apps.InAppMessages.Stats.Request.GetQuery {
    public enum GroupBy: String, Hashable, Sendable, Form.Coded {
        case pageName = "page_name"
        case elementName = "element_name"
    }
}

extension OneSignal.API.Apps.InAppMessages.Stats.Request.GetQuery {
    public enum ClickType: String, Hashable, Sendable, Form.Coded {
        case all
        case first
    }
}
