public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import OneSignal_Types

extension OneSignalContracts.API.Apps.InAppMessages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(
                appId: String,
                inAppMessageId: String,
                _ query: OneSignalContracts.API.Apps.InAppMessages.Stats.Request.GetQuery
            ) async throws(OneSignal.Failure) -> OneSignal.InAppMessageStatsResponse
        }
    }
}

extension OneSignalContracts.API.Apps.InAppMessages.Stats: HTTP.Interface {}

extension OneSignalContracts.API.Apps.InAppMessages.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apps"
        \.appId
        "in_app_messages"
        \.inAppMessageId
        "stats"
        HTTP.Query.form(OneSignalContracts.API.Apps.InAppMessages.Stats.Request.GetQuery.self)
    }
}

extension OneSignalContracts.API.Apps.InAppMessages.Stats {
    public enum Request {}
}

extension OneSignalContracts.API.Apps.InAppMessages.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var groupBy: OneSignal.Joined<OneSignalContracts.API.Apps.InAppMessages.Stats.Request.GetQuery.GroupBy>?
        public var clickType: OneSignalContracts.API.Apps.InAppMessages.Stats.Request.GetQuery.ClickType?
        public var pageNames: OneSignal.Joined<String>?
        public var elementNames: OneSignal.Joined<String>?
        public var showDeletedPages: Bool?
        public var showDeletedElements: Bool?

        public init(
            groupBy: OneSignal.Joined<OneSignalContracts.API.Apps.InAppMessages.Stats.Request.GetQuery.GroupBy>? = nil,
            clickType: OneSignalContracts.API.Apps.InAppMessages.Stats.Request.GetQuery.ClickType? = nil,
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

extension OneSignalContracts.API.Apps.InAppMessages.Stats.Request.GetQuery.GroupBy {
    public var description: String { rawValue }
}

extension OneSignalContracts.API.Apps.InAppMessages.Stats.Request.GetQuery.ClickType {
    public var description: String { rawValue }
}

extension OneSignalContracts.API.Apps.InAppMessages.Stats.Request.GetQuery {
    public enum GroupBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pageName = "page_name"
        case elementName = "element_name"
    }
}

extension OneSignalContracts.API.Apps.InAppMessages.Stats.Request.GetQuery {
    public enum ClickType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case first
    }
}
