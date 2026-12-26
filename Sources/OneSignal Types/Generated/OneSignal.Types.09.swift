import Coder_Macros
public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationWithMeta: Hashable, Sendable, JSON.Coded {
        public var appId: String
        public var includedSegments: [String]?
        public var excludedSegments: [String]?
        public var includeSubscriptionIds: [String]?
        public var includeEmailTokens: [String]?
        public var emailTo: [String]?
        public var includePhoneNumbers: [String]?
        public var includeIosTokens: [String]?
        public var includeWpWnsUris: [String]?
        public var includeAmazonRegIds: [String]?
        public var includeChromeRegIds: [String]?
        public var includeChromeWebRegIds: [String]?
        public var includeAndroidRegIds: [String]?
        public var includeAliases: [String: [String]]?
        public var targetChannel: OneSignal.NotificationWithMeta.TargetChannel?
        public var id: String?
        public var value: Int64?
        public var name: String?
        public var aggregation: OneSignal.NotificationWithMeta.Aggregation?
        @Named("isIos")
        public var isIos: Bool?
        @Named("isAndroid")
        public var isAndroid: Bool?
        @Named("isHuawei")
        public var isHuawei: Bool?
        @Named("isAnyWeb")
        public var isAnyWeb: Bool?
        @Named("isChromeWeb")
        public var isChromeWeb: Bool?
        @Named("isFirefox")
        public var isFirefox: Bool?
        @Named("isSafari")
        public var isSafari: Bool?
        @Named("isWP_WNS")
        public var isWpWns: Bool?
        @Named("isAdm")
        public var isAdm: Bool?
        @Named("isChrome")
        public var isChrome: Bool?
        public var externalId: String?
        public var idempotencyKey: String?
        public var contents: OneSignal.NotificationWithMeta.Contents?
        public var headings: OneSignal.NotificationWithMeta.Headings?
        public var subtitle: OneSignal.NotificationWithMeta.Subtitle?
        public var data: JSON?
        public var huaweiMsgType: String?
        public var url: String?
        public var webUrl: String?
        public var appUrl: String?
        public var iosAttachments: JSON?
        public var templateId: String?
        public var contentAvailable: Bool?
        public var mutableContent: Bool?
        public var targetContentIdentifier: String?
        public var bigPicture: String?
        public var globalImage: String?
        public var huaweiBigPicture: String?
        public var admBigPicture: String?
        public var chromeBigPicture: String?
        public var chromeWebImage: String?
        public var buttons: [OneSignal.Button]?
        public var webButtons: [OneSignal.WebButton]?
        public var iosCategory: String?
        public var androidChannelId: String?
        public var huaweiChannelId: String?
        public var existingAndroidChannelId: String?
        public var huaweiExistingChannelId: String?
        public var androidBackgroundLayout: OneSignal.BasicNotificationAllOfAndroidBackgroundLayout?
        public var smallIcon: String?
        public var huaweiSmallIcon: String?
        public var largeIcon: String?
        public var huaweiLargeIcon: String?
        public var admSmallIcon: String?
        public var admLargeIcon: String?
        public var chromeWebIcon: String?
        public var chromeWebBadge: String?
        public var firefoxIcon: String?
        public var chromeIcon: String?
        public var iosSound: String?
        public var androidSound: String?
        public var huaweiSound: String?
        public var admSound: String?
        public var wpWnsSound: String?
        public var androidLedColor: String?
        public var huaweiLedColor: String?
        public var androidAccentColor: String?
        public var huaweiAccentColor: String?
        public var androidVisibility: Int64?
        public var huaweiVisibility: Int64?
        @Named("ios_badgeType")
        public var iosBadgeType: String?
        @Named("ios_badgeCount")
        public var iosBadgeCount: Int64?
        public var collapseId: String?
        public var webPushTopic: String?
        public var apnsAlert: JSON?
        public var delayedOption: String?
        public var deliveryTimeOfDay: String?
        public var ttl: Int64?
        public var priority: Int64?
        public var apnsPushTypeOverride: String?
        public var throttleRatePerMinute: Int64?
        public var androidGroup: String?
        public var androidGroupMessage: String?
        public var admGroup: String?
        public var admGroupMessage: JSON?
        public var threadId: String?
        public var summaryArg: String?
        public var summaryArgCount: Int64?
        public var iosRelevanceScore: Double?
        public var iosInterruptionLevel: String?
        public var emailSubject: String?
        public var emailBody: String?
        public var emailFromName: String?
        public var emailFromAddress: String?
        public var emailReplyToAddress: String?
        public var emailPreheader: String?
        public var disableEmailClickTracking: Bool?
        public var includeUnsubscribed: Bool?
        public var emailBcc: [String]?
        public var emailSenderDomain: String?
        public var kind: String?
        public var emailWarmUp: OneSignal.EmailWarmUp?
        public var smsFrom: String?
        public var smsMediaUrls: [String]?
        public var filters: [OneSignal.FilterExpression]?
        public var customData: JSON?
        public var huaweiBadgeClass: String?
        public var huaweiBadgeAddNum: Int64?
        public var huaweiBadgeSetNum: Int64?
        public var huaweiCategory: OneSignal.NotificationWithMeta.HuaweiCategory?
        public var huaweiBiTag: String?
        public var successful: Int64?
        public var failed: Int64?
        public var errored: Int64?
        public var converted: Int64?
        public var received: Int64?
        public var outcomes: [OneSignal.OutcomeData]?
        public var remaining: Int64?
        public var queuedAt: Int64?
        public var sendAfter: Int64?
        public var completedAt: Int64?
        public var platformDeliveryStats: OneSignal.PlatformDeliveryData?
        public var canceled: Bool?
        public var bccSent: Int64?

        public init(
            appId: String,
            includedSegments: [String]? = nil,
            excludedSegments: [String]? = nil,
            includeSubscriptionIds: [String]? = nil,
            includeEmailTokens: [String]? = nil,
            emailTo: [String]? = nil,
            includePhoneNumbers: [String]? = nil,
            includeIosTokens: [String]? = nil,
            includeWpWnsUris: [String]? = nil,
            includeAmazonRegIds: [String]? = nil,
            includeChromeRegIds: [String]? = nil,
            includeChromeWebRegIds: [String]? = nil,
            includeAndroidRegIds: [String]? = nil,
            includeAliases: [String: [String]]? = nil,
            targetChannel: OneSignal.NotificationWithMeta.TargetChannel? = nil,
            id: String? = nil,
            value: Int64? = nil,
            name: String? = nil,
            aggregation: OneSignal.NotificationWithMeta.Aggregation? = nil,
            isIos: Bool? = nil,
            isAndroid: Bool? = nil,
            isHuawei: Bool? = nil,
            isAnyWeb: Bool? = nil,
            isChromeWeb: Bool? = nil,
            isFirefox: Bool? = nil,
            isSafari: Bool? = nil,
            isWpWns: Bool? = nil,
            isAdm: Bool? = nil,
            isChrome: Bool? = nil,
            externalId: String? = nil,
            idempotencyKey: String? = nil,
            contents: OneSignal.NotificationWithMeta.Contents? = nil,
            headings: OneSignal.NotificationWithMeta.Headings? = nil,
            subtitle: OneSignal.NotificationWithMeta.Subtitle? = nil,
            data: JSON? = nil,
            huaweiMsgType: String? = nil,
            url: String? = nil,
            webUrl: String? = nil,
            appUrl: String? = nil,
            iosAttachments: JSON? = nil,
            templateId: String? = nil,
            contentAvailable: Bool? = nil,
            mutableContent: Bool? = nil,
            targetContentIdentifier: String? = nil,
            bigPicture: String? = nil,
            globalImage: String? = nil,
            huaweiBigPicture: String? = nil,
            admBigPicture: String? = nil,
            chromeBigPicture: String? = nil,
            chromeWebImage: String? = nil,
            buttons: [OneSignal.Button]? = nil,
            webButtons: [OneSignal.WebButton]? = nil,
            iosCategory: String? = nil,
            androidChannelId: String? = nil,
            huaweiChannelId: String? = nil,
            existingAndroidChannelId: String? = nil,
            huaweiExistingChannelId: String? = nil,
            androidBackgroundLayout: OneSignal.BasicNotificationAllOfAndroidBackgroundLayout? = nil,
            smallIcon: String? = nil,
            huaweiSmallIcon: String? = nil,
            largeIcon: String? = nil,
            huaweiLargeIcon: String? = nil,
            admSmallIcon: String? = nil,
            admLargeIcon: String? = nil,
            chromeWebIcon: String? = nil,
            chromeWebBadge: String? = nil,
            firefoxIcon: String? = nil,
            chromeIcon: String? = nil,
            iosSound: String? = nil,
            androidSound: String? = nil,
            huaweiSound: String? = nil,
            admSound: String? = nil,
            wpWnsSound: String? = nil,
            androidLedColor: String? = nil,
            huaweiLedColor: String? = nil,
            androidAccentColor: String? = nil,
            huaweiAccentColor: String? = nil,
            androidVisibility: Int64? = nil,
            huaweiVisibility: Int64? = nil,
            iosBadgeType: String? = nil,
            iosBadgeCount: Int64? = nil,
            collapseId: String? = nil,
            webPushTopic: String? = nil,
            apnsAlert: JSON? = nil,
            delayedOption: String? = nil,
            deliveryTimeOfDay: String? = nil,
            ttl: Int64? = nil,
            priority: Int64? = nil,
            apnsPushTypeOverride: String? = nil,
            throttleRatePerMinute: Int64? = nil,
            androidGroup: String? = nil,
            androidGroupMessage: String? = nil,
            admGroup: String? = nil,
            admGroupMessage: JSON? = nil,
            threadId: String? = nil,
            summaryArg: String? = nil,
            summaryArgCount: Int64? = nil,
            iosRelevanceScore: Double? = nil,
            iosInterruptionLevel: String? = nil,
            emailSubject: String? = nil,
            emailBody: String? = nil,
            emailFromName: String? = nil,
            emailFromAddress: String? = nil,
            emailReplyToAddress: String? = nil,
            emailPreheader: String? = nil,
            disableEmailClickTracking: Bool? = nil,
            includeUnsubscribed: Bool? = nil,
            emailBcc: [String]? = nil,
            emailSenderDomain: String? = nil,
            kind: String? = nil,
            emailWarmUp: OneSignal.EmailWarmUp? = nil,
            smsFrom: String? = nil,
            smsMediaUrls: [String]? = nil,
            filters: [OneSignal.FilterExpression]? = nil,
            customData: JSON? = nil,
            huaweiBadgeClass: String? = nil,
            huaweiBadgeAddNum: Int64? = nil,
            huaweiBadgeSetNum: Int64? = nil,
            huaweiCategory: OneSignal.NotificationWithMeta.HuaweiCategory? = nil,
            huaweiBiTag: String? = nil,
            successful: Int64? = nil,
            failed: Int64? = nil,
            errored: Int64? = nil,
            converted: Int64? = nil,
            received: Int64? = nil,
            outcomes: [OneSignal.OutcomeData]? = nil,
            remaining: Int64? = nil,
            queuedAt: Int64? = nil,
            sendAfter: Int64? = nil,
            completedAt: Int64? = nil,
            platformDeliveryStats: OneSignal.PlatformDeliveryData? = nil,
            canceled: Bool? = nil,
            bccSent: Int64? = nil
        ) {
            self.appId = appId
            self.includedSegments = includedSegments
            self.excludedSegments = excludedSegments
            self.includeSubscriptionIds = includeSubscriptionIds
            self.includeEmailTokens = includeEmailTokens
            self.emailTo = emailTo
            self.includePhoneNumbers = includePhoneNumbers
            self.includeIosTokens = includeIosTokens
            self.includeWpWnsUris = includeWpWnsUris
            self.includeAmazonRegIds = includeAmazonRegIds
            self.includeChromeRegIds = includeChromeRegIds
            self.includeChromeWebRegIds = includeChromeWebRegIds
            self.includeAndroidRegIds = includeAndroidRegIds
            self.includeAliases = includeAliases
            self.targetChannel = targetChannel
            self.id = id
            self.value = value
            self.name = name
            self.aggregation = aggregation
            self.isIos = isIos
            self.isAndroid = isAndroid
            self.isHuawei = isHuawei
            self.isAnyWeb = isAnyWeb
            self.isChromeWeb = isChromeWeb
            self.isFirefox = isFirefox
            self.isSafari = isSafari
            self.isWpWns = isWpWns
            self.isAdm = isAdm
            self.isChrome = isChrome
            self.externalId = externalId
            self.idempotencyKey = idempotencyKey
            self.contents = contents
            self.headings = headings
            self.subtitle = subtitle
            self.data = data
            self.huaweiMsgType = huaweiMsgType
            self.url = url
            self.webUrl = webUrl
            self.appUrl = appUrl
            self.iosAttachments = iosAttachments
            self.templateId = templateId
            self.contentAvailable = contentAvailable
            self.mutableContent = mutableContent
            self.targetContentIdentifier = targetContentIdentifier
            self.bigPicture = bigPicture
            self.globalImage = globalImage
            self.huaweiBigPicture = huaweiBigPicture
            self.admBigPicture = admBigPicture
            self.chromeBigPicture = chromeBigPicture
            self.chromeWebImage = chromeWebImage
            self.buttons = buttons
            self.webButtons = webButtons
            self.iosCategory = iosCategory
            self.androidChannelId = androidChannelId
            self.huaweiChannelId = huaweiChannelId
            self.existingAndroidChannelId = existingAndroidChannelId
            self.huaweiExistingChannelId = huaweiExistingChannelId
            self.androidBackgroundLayout = androidBackgroundLayout
            self.smallIcon = smallIcon
            self.huaweiSmallIcon = huaweiSmallIcon
            self.largeIcon = largeIcon
            self.huaweiLargeIcon = huaweiLargeIcon
            self.admSmallIcon = admSmallIcon
            self.admLargeIcon = admLargeIcon
            self.chromeWebIcon = chromeWebIcon
            self.chromeWebBadge = chromeWebBadge
            self.firefoxIcon = firefoxIcon
            self.chromeIcon = chromeIcon
            self.iosSound = iosSound
            self.androidSound = androidSound
            self.huaweiSound = huaweiSound
            self.admSound = admSound
            self.wpWnsSound = wpWnsSound
            self.androidLedColor = androidLedColor
            self.huaweiLedColor = huaweiLedColor
            self.androidAccentColor = androidAccentColor
            self.huaweiAccentColor = huaweiAccentColor
            self.androidVisibility = androidVisibility
            self.huaweiVisibility = huaweiVisibility
            self.iosBadgeType = iosBadgeType
            self.iosBadgeCount = iosBadgeCount
            self.collapseId = collapseId
            self.webPushTopic = webPushTopic
            self.apnsAlert = apnsAlert
            self.delayedOption = delayedOption
            self.deliveryTimeOfDay = deliveryTimeOfDay
            self.ttl = ttl
            self.priority = priority
            self.apnsPushTypeOverride = apnsPushTypeOverride
            self.throttleRatePerMinute = throttleRatePerMinute
            self.androidGroup = androidGroup
            self.androidGroupMessage = androidGroupMessage
            self.admGroup = admGroup
            self.admGroupMessage = admGroupMessage
            self.threadId = threadId
            self.summaryArg = summaryArg
            self.summaryArgCount = summaryArgCount
            self.iosRelevanceScore = iosRelevanceScore
            self.iosInterruptionLevel = iosInterruptionLevel
            self.emailSubject = emailSubject
            self.emailBody = emailBody
            self.emailFromName = emailFromName
            self.emailFromAddress = emailFromAddress
            self.emailReplyToAddress = emailReplyToAddress
            self.emailPreheader = emailPreheader
            self.disableEmailClickTracking = disableEmailClickTracking
            self.includeUnsubscribed = includeUnsubscribed
            self.emailBcc = emailBcc
            self.emailSenderDomain = emailSenderDomain
            self.kind = kind
            self.emailWarmUp = emailWarmUp
            self.smsFrom = smsFrom
            self.smsMediaUrls = smsMediaUrls
            self.filters = filters
            self.customData = customData
            self.huaweiBadgeClass = huaweiBadgeClass
            self.huaweiBadgeAddNum = huaweiBadgeAddNum
            self.huaweiBadgeSetNum = huaweiBadgeSetNum
            self.huaweiCategory = huaweiCategory
            self.huaweiBiTag = huaweiBiTag
            self.successful = successful
            self.failed = failed
            self.errored = errored
            self.converted = converted
            self.received = received
            self.outcomes = outcomes
            self.remaining = remaining
            self.queuedAt = queuedAt
            self.sendAfter = sendAfter
            self.completedAt = completedAt
            self.platformDeliveryStats = platformDeliveryStats
            self.canceled = canceled
            self.bccSent = bccSent
        }
    }
}

extension OneSignal.NotificationWithMeta.TargetChannel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "push": .push
            case "email": .email
            case "sms": .sms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .push: "push"
        case .email: "email"
        case .sms: "sms"
        case .other(let value): value
        }
    }
}

extension OneSignal.NotificationWithMeta.Aggregation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sum": .sum
            case "count": .count
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sum: "sum"
        case .count: "count"
        case .other(let value): value
        }
    }
}

extension OneSignal.NotificationWithMeta.HuaweiCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IM": .im
            case "VOIP": .voip
            case "SUBSCRIPTION": .subscription
            case "TRAVEL": .travel
            case "HEALTH": .health
            case "WORK": .work
            case "ACCOUNT": .account
            case "EXPRESS": .express
            case "FINANCE": .finance
            case "DEVICE_REMINDER": .deviceReminder
            case "MAIL": .mail
            case "MARKETING": .marketing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .im: "IM"
        case .voip: "VOIP"
        case .subscription: "SUBSCRIPTION"
        case .travel: "TRAVEL"
        case .health: "HEALTH"
        case .work: "WORK"
        case .account: "ACCOUNT"
        case .express: "EXPRESS"
        case .finance: "FINANCE"
        case .deviceReminder: "DEVICE_REMINDER"
        case .mail: "MAIL"
        case .marketing: "MARKETING"
        case .other(let value): value
        }
    }
}

extension OneSignal.NotificationWithMeta {
    public enum TargetChannel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case push
        case email
        case sms
        case other(String)
    }
}

extension OneSignal.NotificationWithMeta {
    public enum Aggregation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sum
        case count
        case other(String)
    }
}

extension OneSignal.NotificationWithMeta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contents: Hashable, Sendable, JSON.Coded {
        public var en: String?
        public var ar: String?
        public var bs: String?
        public var bg: String?
        public var ca: String?
        @Named("zh-Hans")
        public var zhHans: String?
        @Named("zh-Hant")
        public var zhHant: String?
        public var zh: String?
        public var hr: String?
        public var cs: String?
        public var da: String?
        public var nl: String?
        public var et: String?
        public var fi: String?
        public var fr: String?
        public var ka: String?
        public var de: String?
        public var el: String?
        public var hi: String?
        public var he: String?
        public var hu: String?
        public var id: String?
        public var it: String?
        public var ja: String?
        public var ko: String?
        public var lv: String?
        public var lt: String?
        public var ms: String?
        public var nb: String?
        public var pl: String?
        public var fa: String?
        public var pt: String?
        public var pa: String?
        public var ro: String?
        public var ru: String?
        public var sr: String?
        public var sk: String?
        public var es: String?
        public var sv: String?
        public var th: String?
        public var tr: String?
        public var uk: String?
        public var vi: String?

        public init(
            en: String? = nil,
            ar: String? = nil,
            bs: String? = nil,
            bg: String? = nil,
            ca: String? = nil,
            zhHans: String? = nil,
            zhHant: String? = nil,
            zh: String? = nil,
            hr: String? = nil,
            cs: String? = nil,
            da: String? = nil,
            nl: String? = nil,
            et: String? = nil,
            fi: String? = nil,
            fr: String? = nil,
            ka: String? = nil,
            de: String? = nil,
            el: String? = nil,
            hi: String? = nil,
            he: String? = nil,
            hu: String? = nil,
            id: String? = nil,
            it: String? = nil,
            ja: String? = nil,
            ko: String? = nil,
            lv: String? = nil,
            lt: String? = nil,
            ms: String? = nil,
            nb: String? = nil,
            pl: String? = nil,
            fa: String? = nil,
            pt: String? = nil,
            pa: String? = nil,
            ro: String? = nil,
            ru: String? = nil,
            sr: String? = nil,
            sk: String? = nil,
            es: String? = nil,
            sv: String? = nil,
            th: String? = nil,
            tr: String? = nil,
            uk: String? = nil,
            vi: String? = nil
        ) {
            self.en = en
            self.ar = ar
            self.bs = bs
            self.bg = bg
            self.ca = ca
            self.zhHans = zhHans
            self.zhHant = zhHant
            self.zh = zh
            self.hr = hr
            self.cs = cs
            self.da = da
            self.nl = nl
            self.et = et
            self.fi = fi
            self.fr = fr
            self.ka = ka
            self.de = de
            self.el = el
            self.hi = hi
            self.he = he
            self.hu = hu
            self.id = id
            self.it = it
            self.ja = ja
            self.ko = ko
            self.lv = lv
            self.lt = lt
            self.ms = ms
            self.nb = nb
            self.pl = pl
            self.fa = fa
            self.pt = pt
            self.pa = pa
            self.ro = ro
            self.ru = ru
            self.sr = sr
            self.sk = sk
            self.es = es
            self.sv = sv
            self.th = th
            self.tr = tr
            self.uk = uk
            self.vi = vi
        }
    }
}

extension OneSignal.NotificationWithMeta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headings: Hashable, Sendable, JSON.Coded {
        public var en: String?
        public var ar: String?
        public var bs: String?
        public var bg: String?
        public var ca: String?
        @Named("zh-Hans")
        public var zhHans: String?
        @Named("zh-Hant")
        public var zhHant: String?
        public var zh: String?
        public var hr: String?
        public var cs: String?
        public var da: String?
        public var nl: String?
        public var et: String?
        public var fi: String?
        public var fr: String?
        public var ka: String?
        public var de: String?
        public var el: String?
        public var hi: String?
        public var he: String?
        public var hu: String?
        public var id: String?
        public var it: String?
        public var ja: String?
        public var ko: String?
        public var lv: String?
        public var lt: String?
        public var ms: String?
        public var nb: String?
        public var pl: String?
        public var fa: String?
        public var pt: String?
        public var pa: String?
        public var ro: String?
        public var ru: String?
        public var sr: String?
        public var sk: String?
        public var es: String?
        public var sv: String?
        public var th: String?
        public var tr: String?
        public var uk: String?
        public var vi: String?

        public init(
            en: String? = nil,
            ar: String? = nil,
            bs: String? = nil,
            bg: String? = nil,
            ca: String? = nil,
            zhHans: String? = nil,
            zhHant: String? = nil,
            zh: String? = nil,
            hr: String? = nil,
            cs: String? = nil,
            da: String? = nil,
            nl: String? = nil,
            et: String? = nil,
            fi: String? = nil,
            fr: String? = nil,
            ka: String? = nil,
            de: String? = nil,
            el: String? = nil,
            hi: String? = nil,
            he: String? = nil,
            hu: String? = nil,
            id: String? = nil,
            it: String? = nil,
            ja: String? = nil,
            ko: String? = nil,
            lv: String? = nil,
            lt: String? = nil,
            ms: String? = nil,
            nb: String? = nil,
            pl: String? = nil,
            fa: String? = nil,
            pt: String? = nil,
            pa: String? = nil,
            ro: String? = nil,
            ru: String? = nil,
            sr: String? = nil,
            sk: String? = nil,
            es: String? = nil,
            sv: String? = nil,
            th: String? = nil,
            tr: String? = nil,
            uk: String? = nil,
            vi: String? = nil
        ) {
            self.en = en
            self.ar = ar
            self.bs = bs
            self.bg = bg
            self.ca = ca
            self.zhHans = zhHans
            self.zhHant = zhHant
            self.zh = zh
            self.hr = hr
            self.cs = cs
            self.da = da
            self.nl = nl
            self.et = et
            self.fi = fi
            self.fr = fr
            self.ka = ka
            self.de = de
            self.el = el
            self.hi = hi
            self.he = he
            self.hu = hu
            self.id = id
            self.it = it
            self.ja = ja
            self.ko = ko
            self.lv = lv
            self.lt = lt
            self.ms = ms
            self.nb = nb
            self.pl = pl
            self.fa = fa
            self.pt = pt
            self.pa = pa
            self.ro = ro
            self.ru = ru
            self.sr = sr
            self.sk = sk
            self.es = es
            self.sv = sv
            self.th = th
            self.tr = tr
            self.uk = uk
            self.vi = vi
        }
    }
}

extension OneSignal.NotificationWithMeta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subtitle: Hashable, Sendable, JSON.Coded {
        public var en: String?
        public var ar: String?
        public var bs: String?
        public var bg: String?
        public var ca: String?
        @Named("zh-Hans")
        public var zhHans: String?
        @Named("zh-Hant")
        public var zhHant: String?
        public var zh: String?
        public var hr: String?
        public var cs: String?
        public var da: String?
        public var nl: String?
        public var et: String?
        public var fi: String?
        public var fr: String?
        public var ka: String?
        public var de: String?
        public var el: String?
        public var hi: String?
        public var he: String?
        public var hu: String?
        public var id: String?
        public var it: String?
        public var ja: String?
        public var ko: String?
        public var lv: String?
        public var lt: String?
        public var ms: String?
        public var nb: String?
        public var pl: String?
        public var fa: String?
        public var pt: String?
        public var pa: String?
        public var ro: String?
        public var ru: String?
        public var sr: String?
        public var sk: String?
        public var es: String?
        public var sv: String?
        public var th: String?
        public var tr: String?
        public var uk: String?
        public var vi: String?

        public init(
            en: String? = nil,
            ar: String? = nil,
            bs: String? = nil,
            bg: String? = nil,
            ca: String? = nil,
            zhHans: String? = nil,
            zhHant: String? = nil,
            zh: String? = nil,
            hr: String? = nil,
            cs: String? = nil,
            da: String? = nil,
            nl: String? = nil,
            et: String? = nil,
            fi: String? = nil,
            fr: String? = nil,
            ka: String? = nil,
            de: String? = nil,
            el: String? = nil,
            hi: String? = nil,
            he: String? = nil,
            hu: String? = nil,
            id: String? = nil,
            it: String? = nil,
            ja: String? = nil,
            ko: String? = nil,
            lv: String? = nil,
            lt: String? = nil,
            ms: String? = nil,
            nb: String? = nil,
            pl: String? = nil,
            fa: String? = nil,
            pt: String? = nil,
            pa: String? = nil,
            ro: String? = nil,
            ru: String? = nil,
            sr: String? = nil,
            sk: String? = nil,
            es: String? = nil,
            sv: String? = nil,
            th: String? = nil,
            tr: String? = nil,
            uk: String? = nil,
            vi: String? = nil
        ) {
            self.en = en
            self.ar = ar
            self.bs = bs
            self.bg = bg
            self.ca = ca
            self.zhHans = zhHans
            self.zhHant = zhHant
            self.zh = zh
            self.hr = hr
            self.cs = cs
            self.da = da
            self.nl = nl
            self.et = et
            self.fi = fi
            self.fr = fr
            self.ka = ka
            self.de = de
            self.el = el
            self.hi = hi
            self.he = he
            self.hu = hu
            self.id = id
            self.it = it
            self.ja = ja
            self.ko = ko
            self.lv = lv
            self.lt = lt
            self.ms = ms
            self.nb = nb
            self.pl = pl
            self.fa = fa
            self.pt = pt
            self.pa = pa
            self.ro = ro
            self.ru = ru
            self.sr = sr
            self.sk = sk
            self.es = es
            self.sv = sv
            self.th = th
            self.tr = tr
            self.uk = uk
            self.vi = vi
        }
    }
}

extension OneSignal.NotificationWithMeta {
    public enum HuaweiCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case im
        case voip
        case subscription
        case travel
        case health
        case work
        case account
        case express
        case finance
        case deviceReminder
        case mail
        case marketing
        case other(String)
    }
}
