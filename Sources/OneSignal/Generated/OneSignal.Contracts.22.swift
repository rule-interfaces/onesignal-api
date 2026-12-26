public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OneSignalContracts.API.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auth: Auth.Interface, Sendable {
        public protocol Interface {
            var tokens: OneSignalContracts.API.Apps.Auth.Tokens { get }
        }
    }
}

extension OneSignalContracts.API.Apps.Auth: HTTP.Interface {}
