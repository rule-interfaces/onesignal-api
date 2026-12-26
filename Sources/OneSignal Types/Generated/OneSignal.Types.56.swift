public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateResource: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var channel: OneSignal.TemplateResource.Channel?
        public var content: JSON?

        public init(
            id: String? = nil,
            name: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            channel: OneSignal.TemplateResource.Channel? = nil,
            content: JSON? = nil
        ) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.channel = channel
            self.content = content
        }
    }
}

extension OneSignal.TemplateResource.Channel {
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

extension OneSignal.TemplateResource {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case push
        case email
        case sms
        case other(String)
    }
}
