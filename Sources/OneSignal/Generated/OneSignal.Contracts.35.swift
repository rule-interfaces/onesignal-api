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

extension OneSignal.API.Players {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CsvExport: CsvExport.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: OneSignal.API.Players.CsvExport.Request.CreateQuery,
                _ request: OneSignal.API.Players.CsvExport.Request.Create
            ) async throws(OneSignal.Failure) -> OneSignal.ExportSubscriptionsSuccessResponse
        }
    }
}

extension OneSignal.API.Players.CsvExport: HTTP.Interface {}

extension OneSignal.API.Players.CsvExport.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "players/csv_export"
        HTTP.Query.form(OneSignal.API.Players.CsvExport.Request.CreateQuery.self)
        HTTP.Body.json(OneSignal.API.Players.CsvExport.Request.Create.self)
    }
}

extension OneSignal.API.Players.CsvExport {
    public enum Request {}
}

extension OneSignal.API.Players.CsvExport.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var appId: String

        public init(appId: String) {
            self.appId = appId
        }
    }
}

extension OneSignal.API.Players.CsvExport.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var extraFields: [String]?
        public var lastActiveSince: String?
        public var segmentName: String?
        public var segmentId: String?
        public var includeUnsubscribed: Bool?

        public init(extraFields: [String]? = nil, lastActiveSince: String? = nil, segmentName: String? = nil, segmentId: String? = nil, includeUnsubscribed: Bool? = nil) {
            self.extraFields = extraFields
            self.lastActiveSince = lastActiveSince
            self.segmentName = segmentName
            self.segmentId = segmentId
            self.includeUnsubscribed = includeUnsubscribed
        }
    }
}
