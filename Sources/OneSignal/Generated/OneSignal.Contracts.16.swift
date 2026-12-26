public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OneSignalContracts.API.Apps.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            var identity: OneSignalContracts.API.Apps.Subscriptions.User.Identity { get }
        }
    }
}

extension OneSignalContracts.API.Apps.Subscriptions.User: HTTP.Interface {}
