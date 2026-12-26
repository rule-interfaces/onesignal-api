public import JSON
public import OneSignal_Types

extension OneSignal.Path.App {
    public struct Activity: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
        package let activityId: String
    }
}

extension OneSignal.Path.App {
    public func activity(_ activityId: String) -> OneSignal.Path.App.Activity { .init(contract: contract, appId: appId, activityId: activityId) }
}

extension OneSignal.Path.App.Activity {
    public func notifications(
        name: String,
        event: OneSignalContracts.API.Apps.LiveActivities.Request.Notifications.Event,
        eventUpdates: JSON,
        contents: OneSignal.LanguageStringMap? = nil,
        headings: OneSignal.LanguageStringMap? = nil,
        sound: String? = nil,
        iosSound: String? = nil,
        staleDate: Int64? = nil,
        dismissalDate: Int64? = nil,
        priority: Int64? = nil,
        iosRelevanceScore: Double? = nil
    ) async throws(OneSignal.Failure) -> OneSignal.UpdateLiveActivitySuccessResponse {
        try await self.contract.apps.liveActivities.notifications(
            appId: self.appId,
            activityId: self.activityId,
            OneSignalContracts.API.Apps.LiveActivities.Request.Notifications(
                name: name,
                event: event,
                eventUpdates: eventUpdates,
                contents: contents,
                headings: headings,
                sound: sound,
                iosSound: iosSound,
                staleDate: staleDate,
                dismissalDate: dismissalDate,
                priority: priority,
                iosRelevanceScore: iosRelevanceScore
            )
        )
    }
}
