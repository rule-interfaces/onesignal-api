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

extension OneSignalContracts.API.Journeys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schema: Schema.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OneSignalContracts.API.Journeys.Schema.Request.GetQuery) async throws(OneSignal.Failure) -> OneSignal.JourneySchemaResponse
        }
    }
}

extension OneSignalContracts.API.Journeys.Schema: HTTP.Interface {}

extension OneSignalContracts.API.Journeys.Schema.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "journeys/schema"
        HTTP.Query.form(OneSignalContracts.API.Journeys.Schema.Request.GetQuery.self)
    }
}

extension OneSignalContracts.API.Journeys.Schema {
    public enum Request {}
}

extension OneSignalContracts.API.Journeys.Schema.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var operation: OneSignalContracts.API.Journeys.Schema.Request.GetQuery.Operation

        public init(operation: OneSignalContracts.API.Journeys.Schema.Request.GetQuery.Operation) {
            self.operation = operation
        }
    }
}

extension OneSignalContracts.API.Journeys.Schema.Request.GetQuery.Operation {
    public var description: String { rawValue }
}

extension OneSignalContracts.API.Journeys.Schema.Request.GetQuery {
    public enum Operation: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case create
        case duplicate
        case update
        case updateNode = "update_node"
    }
}
