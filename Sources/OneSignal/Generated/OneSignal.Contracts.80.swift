public import OneSignal_Types

extension OneSignal.Path.App {
    public struct Notification: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
        package let notificationId: String
    }
}

extension OneSignal.Path.App {
    public func notification(_ notificationId: String) -> OneSignal.Path.App.Notification { .init(contract: contract, appId: appId, notificationId: notificationId) }
}

extension OneSignal.Path.App.Notification {
    public func unsubscribe(token: String) async throws(OneSignal.Failure) -> OneSignal.GenericSuccessBoolResponse {
        try await self.contract.apps.notifications.unsubscribe(appId: self.appId, notificationId: self.notificationId, OneSignalContracts.API.Apps.Notifications.Request.UnsubscribeQuery(token: token))
    }
}
