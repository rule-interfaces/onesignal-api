public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OneSignalContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Journeys: Journeys.Interface, Sendable {
        public protocol Interface {
            var schema: OneSignalContracts.API.Journeys.Schema { get }
        }
    }
}

extension OneSignalContracts.API.Journeys: HTTP.Interface {}
