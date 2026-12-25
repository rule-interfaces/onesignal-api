public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OneSignal {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var notifications: OneSignal.API.Notifications { get }
            var apps: OneSignal.API.Apps { get }
            var templates: OneSignal.API.Templates { get }
            var journeys: OneSignal.API.Journeys { get }
            var organizations: OneSignal.API.Organizations { get }
            var players: OneSignal.API.Players { get }
        }
    }
}

extension OneSignal.API: HTTP.Interface {}
