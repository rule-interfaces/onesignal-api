public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InAppMessageStatusPayload: Hashable, Sendable, JSON.Coded {
        public var status: OneSignal.InAppMessageStatusPayload.Status?

        public init(status: OneSignal.InAppMessageStatusPayload.Status? = nil) {
            self.status = status
        }
    }
}

extension OneSignal.InAppMessageStatusPayload.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "scheduled": .scheduled
            case "active": .active
            case "complete": .complete
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "scheduled"
        case .active: "active"
        case .complete: "complete"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension OneSignal.InAppMessageStatusPayload {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case active
        case complete
        case disabled
        case other(String)
    }
}
