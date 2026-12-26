public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyListAudience: Hashable, Sendable, JSON.Coded {
        public var kind: OneSignal.JourneyListAudience.Kind?

        public init(kind: OneSignal.JourneyListAudience.Kind? = nil) {
            self.kind = kind
        }
    }
}

extension OneSignal.JourneyListAudience.Kind {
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

extension OneSignal.JourneyListAudience {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case segment
        case eventTrigger
        case other(String)
    }
}
