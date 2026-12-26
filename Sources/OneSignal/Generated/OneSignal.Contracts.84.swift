public import OneSignal_Types

extension OneSignal.Path.App.Journey {
    public struct Node: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
        package let journeyId: String
        package let nodeId: String
    }
}

extension OneSignal.Path.App.Journey {
    public func node(_ nodeId: String) -> OneSignal.Path.App.Journey.Node { .init(contract: contract, appId: appId, journeyId: journeyId, nodeId: nodeId) }
}

extension OneSignal.Path.App.Journey.Node {
    public func update(
        clientNodeId: String? = nil,
        annotation: String? = nil,
        durationSeconds: Int64? = nil,
        relativeTo: OneSignalContracts.API.Apps.Journeys.Nodes.Request.Update.RelativeTo? = nil,
        windows: [OneSignal.JourneyTimeWindow]? = nil,
        timeZone: String? = nil,
        useUserTimeZone: Bool? = nil,
        templateId: String? = nil,
        iamId: String? = nil,
        userTtlSeconds: Int64? = nil,
        webhookId: String? = nil,
        assignments: [String: String]? = nil,
        randomizeOnEntry: Bool? = nil,
        branches: [OneSignal.JourneyBranch]? = nil,
        expiration: OneSignal.JourneyWaitUntilExpiration? = nil,
        concurrencyKey: String? = nil
    ) async throws(OneSignal.Failure) -> OneSignal.Journey {
        try await self.contract.apps.journeys.nodes.update(
            appId: self.appId,
            journeyId: self.journeyId,
            nodeId: self.nodeId,
            OneSignalContracts.API.Apps.Journeys.Nodes.Request.Update(
                clientNodeId: clientNodeId,
                annotation: annotation,
                durationSeconds: durationSeconds,
                relativeTo: relativeTo,
                windows: windows,
                timeZone: timeZone,
                useUserTimeZone: useUserTimeZone,
                templateId: templateId,
                iamId: iamId,
                userTtlSeconds: userTtlSeconds,
                webhookId: webhookId,
                assignments: assignments,
                randomizeOnEntry: randomizeOnEntry,
                branches: branches,
                expiration: expiration,
                concurrencyKey: concurrencyKey
            )
        )
    }
}
