public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OneSignal.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Journeys: Journeys.Interface, Sendable {
        public protocol Interface {
            var schema: OneSignal.API.Journeys.Schema { get }
        }
    }
}

extension OneSignal.API.Journeys: HTTP.Interface {}
