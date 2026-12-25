public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformDeliveryData: Hashable, Sendable, JSON.Coded {
        public var edgeWebPush: OneSignal.DeliveryData?
        public var chromeWebPush: OneSignal.DeliveryData?
        public var firefoxWebPush: OneSignal.DeliveryData?
        public var safariWebPush: OneSignal.DeliveryData?
        public var android: OneSignal.DeliveryData?
        public var ios: OneSignal.DeliveryData?
        public var sms: OneSignal.PlatformDeliveryData.Sms?
        public var email: OneSignal.PlatformDeliveryData.Email?

        public init(
            edgeWebPush: OneSignal.DeliveryData? = nil,
            chromeWebPush: OneSignal.DeliveryData? = nil,
            firefoxWebPush: OneSignal.DeliveryData? = nil,
            safariWebPush: OneSignal.DeliveryData? = nil,
            android: OneSignal.DeliveryData? = nil,
            ios: OneSignal.DeliveryData? = nil,
            sms: OneSignal.PlatformDeliveryData.Sms? = nil,
            email: OneSignal.PlatformDeliveryData.Email? = nil
        ) {
            self.edgeWebPush = edgeWebPush
            self.chromeWebPush = chromeWebPush
            self.firefoxWebPush = firefoxWebPush
            self.safariWebPush = safariWebPush
            self.android = android
            self.ios = ios
            self.sms = sms
            self.email = email
        }
    }
}

extension OneSignal.PlatformDeliveryData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sms: Hashable, Sendable, JSON.Coded {
        public var successful: Int64?
        public var failed: Int64?
        public var errored: Int64?
        public var converted: Int64?
        public var received: Int64?
        public var providerSuccessful: Int64?
        public var providerFailed: Int64?
        public var providerErrored: Int64?

        public init(
            successful: Int64? = nil,
            failed: Int64? = nil,
            errored: Int64? = nil,
            converted: Int64? = nil,
            received: Int64? = nil,
            providerSuccessful: Int64? = nil,
            providerFailed: Int64? = nil,
            providerErrored: Int64? = nil
        ) {
            self.successful = successful
            self.failed = failed
            self.errored = errored
            self.converted = converted
            self.received = received
            self.providerSuccessful = providerSuccessful
            self.providerFailed = providerFailed
            self.providerErrored = providerErrored
        }
    }
}

extension OneSignal.PlatformDeliveryData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Email: Hashable, Sendable, JSON.Coded {
        public var successful: Int64?
        public var failed: Int64?
        public var errored: Int64?
        public var converted: Int64?
        public var received: Int64?
        public var opened: Int64?
        public var uniqueOpens: Int64?
        public var clicks: Int64?
        public var uniqueClicks: Int64?
        public var bounced: Int64?
        public var reportedSpam: Int64?
        public var unsubscribed: Int64?

        public init(
            successful: Int64? = nil,
            failed: Int64? = nil,
            errored: Int64? = nil,
            converted: Int64? = nil,
            received: Int64? = nil,
            opened: Int64? = nil,
            uniqueOpens: Int64? = nil,
            clicks: Int64? = nil,
            uniqueClicks: Int64? = nil,
            bounced: Int64? = nil,
            reportedSpam: Int64? = nil,
            unsubscribed: Int64? = nil
        ) {
            self.successful = successful
            self.failed = failed
            self.errored = errored
            self.converted = converted
            self.received = received
            self.opened = opened
            self.uniqueOpens = uniqueOpens
            self.clicks = clicks
            self.uniqueClicks = uniqueClicks
            self.bounced = bounced
            self.reportedSpam = reportedSpam
            self.unsubscribed = unsubscribed
        }
    }
}
