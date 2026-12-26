public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentDetails: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var description: String?
        public var createdAt: Int64?
        public var source: OneSignal.SegmentDetails.Source?
        public var filters: [OneSignal.FilterExpression]?

        public init(
            id: String? = nil,
            name: String? = nil,
            description: String? = nil,
            createdAt: Int64? = nil,
            source: OneSignal.SegmentDetails.Source? = nil,
            filters: [OneSignal.FilterExpression]? = nil
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.createdAt = createdAt
            self.source = source
            self.filters = filters
        }
    }
}

extension OneSignal.SegmentDetails.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "custom": .custom
            case "quickstart": .quickstart
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .custom: "custom"
        case .quickstart: "quickstart"
        case .other(let value): value
        }
    }
}

extension OneSignal.SegmentDetails {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case custom
        case quickstart
        case other(String)
    }
}
