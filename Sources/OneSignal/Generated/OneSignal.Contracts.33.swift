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

extension OneSignalContracts.API.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuditLogs: AuditLogs.Interface, Sendable {
        public protocol Interface {
            func get(organizationId: String, _ query: OneSignalContracts.API.Organizations.AuditLogs.Request.GetQuery) async throws(OneSignal.Failure) -> OneSignal.ListAuditLogsSuccessResponse
        }
    }
}

extension OneSignalContracts.API.Organizations.AuditLogs: HTTP.Interface {}

extension OneSignalContracts.API.Organizations.AuditLogs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "organizations"
        \.organizationId
        "audit_logs"
        HTTP.Query.form(OneSignalContracts.API.Organizations.AuditLogs.Request.GetQuery.self)
    }
}

extension OneSignalContracts.API.Organizations.AuditLogs {
    public enum Request {}
}

extension OneSignalContracts.API.Organizations.AuditLogs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startTime: String?
        public var endTime: String?
        public var cursor: String?
        public var limit: Int64?
        public var appIds: [String]?
        public var actions: [String]?
        public var actorIds: [String]?
        public var actorEmails: [String]?
        public var targetTypes: [String]?
        public var targetIds: [String]?
        public var ipAddresses: [String]?

        public init(
            startTime: String? = nil,
            endTime: String? = nil,
            cursor: String? = nil,
            limit: Int64? = nil,
            appIds: [String]? = nil,
            actions: [String]? = nil,
            actorIds: [String]? = nil,
            actorEmails: [String]? = nil,
            targetTypes: [String]? = nil,
            targetIds: [String]? = nil,
            ipAddresses: [String]? = nil
        ) {
            self.startTime = startTime
            self.endTime = endTime
            self.cursor = cursor
            self.limit = limit
            self.appIds = appIds
            self.actions = actions
            self.actorIds = actorIds
            self.actorEmails = actorEmails
            self.targetTypes = targetTypes
            self.targetIds = targetIds
            self.ipAddresses = ipAddresses
        }
    }
}
