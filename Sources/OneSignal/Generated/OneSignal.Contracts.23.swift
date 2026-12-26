public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import OneSignal_Types

extension OneSignalContracts.API.Apps.Journeys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, journeyId: String) async throws(OneSignal.Failure) -> OneSignal.JourneyStats
        }
    }
}

extension OneSignalContracts.API.Apps.Journeys.Stats: HTTP.Interface {}

extension OneSignalContracts.API.Apps.Journeys.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apps"
        \.appId
        "journeys"
        \.journeyId
        "stats"
    }
}
