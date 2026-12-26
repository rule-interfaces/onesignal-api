public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OneSignalContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var auditLogs: OneSignalContracts.API.Organizations.AuditLogs { get }
        }
    }
}

extension OneSignalContracts.API.Organizations: HTTP.Interface {}
