public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OneSignal.API.Apps.Subscriptions {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            var identity: OneSignal.API.Apps.Subscriptions.User.Identity { get }
        }
    }
}

extension OneSignal.API.Apps.Subscriptions.User: HTTP.Interface {}
