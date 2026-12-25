public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyToken: Hashable, Sendable, JSON.Coded {
        public var tokenId: String?
        public var updatedAt: String?
        public var createdAt: String?
        public var name: String?
        public var ipAllowlistMode: OneSignal.ApiKeyToken.IpAllowlistMode?
        public var ipAllowlist: [String]?

        public init(
            tokenId: String? = nil,
            updatedAt: String? = nil,
            createdAt: String? = nil,
            name: String? = nil,
            ipAllowlistMode: OneSignal.ApiKeyToken.IpAllowlistMode? = nil,
            ipAllowlist: [String]? = nil
        ) {
            self.tokenId = tokenId
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.name = name
            self.ipAllowlistMode = ipAllowlistMode
            self.ipAllowlist = ipAllowlist
        }
    }
}

extension OneSignal.ApiKeyToken {
    public enum IpAllowlistMode: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case disabled
        case explicit
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "disabled": .disabled
                case "explicit": .explicit
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .disabled: "disabled"
            case .explicit: "explicit"
            case .other(let value): value
            }
        }
    }
}
