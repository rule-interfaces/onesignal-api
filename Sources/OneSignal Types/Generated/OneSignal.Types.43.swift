public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyNode: Hashable, Sendable, JSON.Coded {
        public var kind: OneSignal.JourneyNode.Kind
        public var id: String?
        public var clientNodeId: String?
        public var annotation: String?
        public var durationSeconds: Int64?
        public var relativeTo: OneSignal.JourneyNode.RelativeTo?
        public var windows: [OneSignal.JourneyTimeWindow]?
        public var timeZone: String?
        public var useUserTimeZone: Bool?
        public var templateId: String?
        public var iamId: String?
        public var userTtlSeconds: Int64?
        public var webhookId: String?
        public var assignments: [String: String]?
        public var randomizeOnEntry: Bool?
        public var branches: [OneSignal.JourneyBranch]?
        public var expiration: OneSignal.JourneyWaitUntilExpiration?

        public init(
            kind: OneSignal.JourneyNode.Kind,
            id: String? = nil,
            clientNodeId: String? = nil,
            annotation: String? = nil,
            durationSeconds: Int64? = nil,
            relativeTo: OneSignal.JourneyNode.RelativeTo? = nil,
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
            expiration: OneSignal.JourneyWaitUntilExpiration? = nil
        ) {
            self.kind = kind
            self.id = id
            self.clientNodeId = clientNodeId
            self.annotation = annotation
            self.durationSeconds = durationSeconds
            self.relativeTo = relativeTo
            self.windows = windows
            self.timeZone = timeZone
            self.useUserTimeZone = useUserTimeZone
            self.templateId = templateId
            self.iamId = iamId
            self.userTtlSeconds = userTtlSeconds
            self.webhookId = webhookId
            self.assignments = assignments
            self.randomizeOnEntry = randomizeOnEntry
            self.branches = branches
            self.expiration = expiration
        }
    }
}

extension OneSignal.JourneyNode.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "wait": .wait
            case "time_window": .timeWindow
            case "send_push": .sendPush
            case "send_email": .sendEmail
            case "send_sms": .sendSms
            case "send_iam": .sendIam
            case "send_webhook": .sendWebhook
            case "tag": .tag
            case "split_range": .splitRange
            case "yes_no": .yesNo
            case "wait_until": .waitUntil
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wait: "wait"
        case .timeWindow: "time_window"
        case .sendPush: "send_push"
        case .sendEmail: "send_email"
        case .sendSms: "send_sms"
        case .sendIam: "send_iam"
        case .sendWebhook: "send_webhook"
        case .tag: "tag"
        case .splitRange: "split_range"
        case .yesNo: "yes_no"
        case .waitUntil: "wait_until"
        case .other(let value): value
        }
    }
}

extension OneSignal.JourneyNode.RelativeTo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "schedule_in_timezone": .scheduleInTimezone
            case "last_active_time": .lastActiveTime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduleInTimezone: "schedule_in_timezone"
        case .lastActiveTime: "last_active_time"
        case .other(let value): value
        }
    }
}

extension OneSignal.JourneyNode {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wait
        case timeWindow
        case sendPush
        case sendEmail
        case sendSms
        case sendIam
        case sendWebhook
        case tag
        case splitRange
        case yesNo
        case waitUntil
        case other(String)
    }
}

extension OneSignal.JourneyNode {
    public enum RelativeTo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduleInTimezone
        case lastActiveTime
        case other(String)
    }
}
