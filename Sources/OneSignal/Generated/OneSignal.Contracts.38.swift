extension OneSignal {
    public struct Path: Sendable {
        let contract: OneSignal.API
        public var notifications: OneSignal.Path.Notifications { .init(contract: contract) }
        public var apps: OneSignal.Path.Apps { .init(contract: contract) }
        public var templates: OneSignal.Path.Templates { .init(contract: contract) }
        public var journeys: OneSignal.Path.Journeys { .init(contract: contract) }
        public var organizations: OneSignal.Path.Organizations { .init(contract: contract) }
        public var players: OneSignal.Path.Players { .init(contract: contract) }
        public func notification(_ notificationId: String) -> OneSignal.Path.Notification { .init(contract: contract, notificationId: notificationId) }
        public func app(_ appId: String) -> OneSignal.Path.App { .init(contract: contract, appId: appId) }
        public func template(_ templateId: String) -> OneSignal.Path.Template { .init(contract: contract, templateId: templateId) }
        public func organization(_ organizationId: String) -> OneSignal.Path.Organization { .init(contract: contract, organizationId: organizationId) }

        public init(_ api: OneSignal.API) { contract = api }
    }
}
