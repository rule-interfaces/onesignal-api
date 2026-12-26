public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyAudience: Hashable, Sendable, JSON.Coded {
        public var kind: OneSignal.JourneyAudience.Kind
        public var includedSegmentIds: [String]?
        public var excludedSegmentIds: [String]?
        public var futureAdditionsOnly: Bool?
        public var name: String?
        public var attributes: [[OneSignal.JourneyEventAttribute]]?

        public init(
            kind: OneSignal.JourneyAudience.Kind,
            includedSegmentIds: [String]? = nil,
            excludedSegmentIds: [String]? = nil,
            futureAdditionsOnly: Bool? = nil,
            name: String? = nil,
            attributes: [[OneSignal.JourneyEventAttribute]]? = nil
        ) {
            self.kind = kind
            self.includedSegmentIds = includedSegmentIds
            self.excludedSegmentIds = excludedSegmentIds
            self.futureAdditionsOnly = futureAdditionsOnly
            self.name = name
            self.attributes = attributes
        }
    }
}

extension OneSignal.JourneyAudience.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "segment": .segment
            case "event_trigger": .eventTrigger
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .segment: "segment"
        case .eventTrigger: "event_trigger"
        case .other(let value): value
        }
    }
}

extension OneSignal.JourneyAudience {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case segment
        case eventTrigger
        case other(String)
    }
}
