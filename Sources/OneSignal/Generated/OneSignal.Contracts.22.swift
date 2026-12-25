public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OneSignal.API.Apps {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auth: Auth.Interface, Sendable {
        public protocol Interface {
            var tokens: OneSignal.API.Apps.Auth.Tokens { get }
        }
    }
}

extension OneSignal.API.Apps.Auth: HTTP.Interface {}
