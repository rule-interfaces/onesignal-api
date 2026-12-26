public import OneSignal_Types

extension OneSignal.Path {
    public struct Notification: Sendable {
        package let contract: OneSignalContracts.API
        package let notificationId: String
    }
}

extension OneSignal.Path {
    public func notification(_ notificationId: String) -> OneSignal.Path.Notification { .init(contract: contract, notificationId: notificationId) }
}

extension OneSignal.Path.Notification {
    public func get(appId: String) async throws(OneSignal.Failure) -> OneSignal.NotificationWithMeta {
        try await self.contract.notifications.get(notificationId: self.notificationId, OneSignalContracts.API.Notifications.Request.GetQuery(appId: appId))
    }

    public func delete(appId: String) async throws(OneSignal.Failure) -> OneSignal.GenericSuccessBoolResponse {
        try await self.contract.notifications.delete(notificationId: self.notificationId, OneSignalContracts.API.Notifications.Request.DeleteQuery(appId: appId))
    }

    public func history(
        events: OneSignalContracts.API.Notifications.Request.History.Events? = nil,
        email: String? = nil,
        appId: String? = nil
    ) async throws(OneSignal.Failure) -> OneSignal.NotificationHistorySuccessResponse {
        try await self.contract.notifications.history(notificationId: self.notificationId, OneSignalContracts.API.Notifications.Request.History(events: events, email: email, appId: appId))
    }

    public func exportEvents(appId: String) async throws(OneSignal.Failure) -> OneSignal.ExportEventsSuccessResponse {
        try await self.contract.notifications.exportEvents(notificationId: self.notificationId, OneSignalContracts.API.Notifications.Request.ExportEventsQuery(appId: appId))
    }
}
