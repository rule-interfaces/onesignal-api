public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateResource: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var createdAt: String?
        public var updatedAt: String?
        public var channel: OneSignal.TemplateResource.Channel?
        public var content: JSON?

        public init(id: String? = nil, name: String? = nil, createdAt: String? = nil, updatedAt: String? = nil, channel: OneSignal.TemplateResource.Channel? = nil, content: JSON? = nil) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.channel = channel
            self.content = content
        }
    }
}

extension OneSignal.TemplateResource {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case push
        case email
        case sms
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "push": .push
                case "email": .email
                case "sms": .sms
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .push: "push"
            case .email: "email"
            case .sms: "sms"
            case .other(let value): value
            }
        }
    }
}
