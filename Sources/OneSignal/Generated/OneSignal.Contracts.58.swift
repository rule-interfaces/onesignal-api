public import JSON
public import OneSignal_Types

extension OneSignal.Path.App.Activities {
    public struct ActivityType: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
        package let activityType: String
    }
}

extension OneSignal.Path.App.Activities {
    public func activityType(_ activityType: String) -> OneSignal.Path.App.Activities.ActivityType { .init(contract: contract, appId: appId, activityType: activityType) }
}

extension OneSignal.Path.App.Activities.ActivityType {
    public func update(
        name: String,
        activityId: String,
        eventAttributes: JSON,
        eventUpdates: JSON,
        contents: OneSignal.LanguageStringMap,
        headings: OneSignal.LanguageStringMap,
        staleDate: Int64? = nil,
        priority: Int64? = nil,
        iosRelevanceScore: Double? = nil,
        idempotencyKey: String? = nil,
        includeAliases: [String: [String]]? = nil,
        includeSubscriptionIds: [String]? = nil,
        includedSegments: [String]? = nil,
        excludedSegments: [String]? = nil,
        filters: [OneSignal.FilterExpression]? = nil
    ) async throws(OneSignal.Failure) -> OneSignal.StartLiveActivitySuccessResponse {
        try await self.contract.apps.activities.activity.update(
            appId: self.appId,
            activityType: self.activityType,
            OneSignalContracts.API.Apps.Activities.Activity.Request.Update(
                name: name,
                activityId: activityId,
                eventAttributes: eventAttributes,
                eventUpdates: eventUpdates,
                contents: contents,
                headings: headings,
                staleDate: staleDate,
                priority: priority,
                iosRelevanceScore: iosRelevanceScore,
                idempotencyKey: idempotencyKey,
                includeAliases: includeAliases,
                includeSubscriptionIds: includeSubscriptionIds,
                includedSegments: includedSegments,
                excludedSegments: excludedSegments,
                filters: filters
            )
        )
    }
}
