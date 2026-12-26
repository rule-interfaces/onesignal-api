public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyCondition: Hashable, Sendable, JSON.Coded {
        public var kind: OneSignal.JourneyCondition.Kind
        public var includedSegmentIds: [String]?
        public var excludedSegmentIds: [String]?
        public var action: OneSignal.JourneyCondition.Action?
        public var sendingNodeId: String?
        public var clientNodeId: String?
        public var name: String?
        public var attributes: [[OneSignal.JourneyEventAttribute]]?
        public var entryEventMatchAttributes: [JSON]?

        public init(
            kind: OneSignal.JourneyCondition.Kind,
            includedSegmentIds: [String]? = nil,
            excludedSegmentIds: [String]? = nil,
            action: OneSignal.JourneyCondition.Action? = nil,
            sendingNodeId: String? = nil,
            clientNodeId: String? = nil,
            name: String? = nil,
            attributes: [[OneSignal.JourneyEventAttribute]]? = nil,
            entryEventMatchAttributes: [JSON]? = nil
        ) {
            self.kind = kind
            self.includedSegmentIds = includedSegmentIds
            self.excludedSegmentIds = excludedSegmentIds
            self.action = action
            self.sendingNodeId = sendingNodeId
            self.clientNodeId = clientNodeId
            self.name = name
            self.attributes = attributes
            self.entryEventMatchAttributes = entryEventMatchAttributes
        }
    }
}

extension OneSignal.JourneyCondition.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "segment_membership": .segmentMembership
            case "on_notification_action": .onNotificationAction
            case "event_trigger": .eventTrigger
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .segmentMembership: "segment_membership"
        case .onNotificationAction: "on_notification_action"
        case .eventTrigger: "event_trigger"
        case .other(let value): value
        }
    }
}

extension OneSignal.JourneyCondition.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "received": .received
            case "clicked": .clicked
            case "opened": .opened
            case "sent": .sent
            case "failed": .failed
            case "unsubscribed": .unsubscribed
            case "reported_as_spam": .reportedAsSpam
            case "hard_bounced": .hardBounced
            case "suppressed": .suppressed
            case "replied": .replied
            case "not_received": .notReceived
            case "not_clicked": .notClicked
            case "not_opened": .notOpened
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .received: "received"
        case .clicked: "clicked"
        case .opened: "opened"
        case .sent: "sent"
        case .failed: "failed"
        case .unsubscribed: "unsubscribed"
        case .reportedAsSpam: "reported_as_spam"
        case .hardBounced: "hard_bounced"
        case .suppressed: "suppressed"
        case .replied: "replied"
        case .notReceived: "not_received"
        case .notClicked: "not_clicked"
        case .notOpened: "not_opened"
        case .other(let value): value
        }
    }
}

extension OneSignal.JourneyCondition {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case segmentMembership
        case onNotificationAction
        case eventTrigger
        case other(String)
    }
}

extension OneSignal.JourneyCondition {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case received
        case clicked
        case opened
        case sent
        case failed
        case unsubscribed
        case reportedAsSpam
        case hardBounced
        case suppressed
        case replied
        case notReceived
        case notClicked
        case notOpened
        case other(String)
    }
}
