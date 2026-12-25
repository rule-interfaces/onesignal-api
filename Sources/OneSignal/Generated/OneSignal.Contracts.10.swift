public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OneSignal.API.Apps {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activities: Activities.Interface, Sendable {
        public protocol Interface {
            var activity: OneSignal.API.Apps.Activities.Activity { get }
        }
    }
}

extension OneSignal.API.Apps.Activities: HTTP.Interface {}
