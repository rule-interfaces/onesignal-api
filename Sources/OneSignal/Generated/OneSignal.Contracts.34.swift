public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OneSignal.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var auditLogs: OneSignal.API.Organizations.AuditLogs { get }
        }
    }
}

extension OneSignal.API.Organizations: HTTP.Interface {}
