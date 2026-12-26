public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OneSignalContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var notifications: OneSignalContracts.API.Notifications { get }
            var apps: OneSignalContracts.API.Apps { get }
            var templates: OneSignalContracts.API.Templates { get }
            var journeys: OneSignalContracts.API.Journeys { get }
            var organizations: OneSignalContracts.API.Organizations { get }
            var players: OneSignalContracts.API.Players { get }
        }
    }
}

extension OneSignalContracts.API: HTTP.Interface {}
