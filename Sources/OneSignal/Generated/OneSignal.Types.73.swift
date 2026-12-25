public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyNodeStats: Hashable, Sendable, JSON.Coded {
        public var kind: OneSignal.JourneyNodeStats.Kind?
        public var waiting: Int64?
        public var completed: Int64?
        public var exitedEarly: Int64?
        public var messageStats: OneSignal.JourneyMessageStats?

        public init(kind: OneSignal.JourneyNodeStats.Kind? = nil, waiting: Int64? = nil, completed: Int64? = nil, exitedEarly: Int64? = nil, messageStats: OneSignal.JourneyMessageStats? = nil) {
            self.kind = kind
            self.waiting = waiting
            self.completed = completed
            self.exitedEarly = exitedEarly
            self.messageStats = messageStats
        }
    }
}

extension OneSignal.JourneyNodeStats {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable {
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
        public var rawValue: String {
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
}
