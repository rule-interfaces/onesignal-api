public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OneSignalContracts.API.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activities: Activities.Interface, Sendable {
        public protocol Interface {
            var activity: OneSignalContracts.API.Apps.Activities.Activity { get }
        }
    }
}

extension OneSignalContracts.API.Apps.Activities: HTTP.Interface {}
