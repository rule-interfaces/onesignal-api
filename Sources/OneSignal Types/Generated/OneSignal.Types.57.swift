public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneySchemaResponse: Hashable, Sendable, JSON.Coded {
        public var operation: OneSignal.JourneySchemaResponse.Operation
        public var document: OneSignal.JourneySchemaResponse.Document
        public var schema: JSON

        public init(operation: OneSignal.JourneySchemaResponse.Operation, document: OneSignal.JourneySchemaResponse.Document, schema: JSON) {
            self.operation = operation
            self.document = document
            self.schema = schema
        }
    }
}

extension OneSignal.JourneySchemaResponse.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "duplicate": .duplicate
            case "update": .update
            case "update_node": .updateNode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .duplicate: "duplicate"
        case .update: "update"
        case .updateNode: "update_node"
        case .other(let value): value
        }
    }
}

extension OneSignal.JourneySchemaResponse.Document {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "body": .body
            case "overrides": .overrides
            case "patch": .patch
            case "merged_node": .mergedNode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .body: "body"
        case .overrides: "overrides"
        case .patch: "patch"
        case .mergedNode: "merged_node"
        case .other(let value): value
        }
    }
}

extension OneSignal.JourneySchemaResponse {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case duplicate
        case update
        case updateNode
        case other(String)
    }
}

extension OneSignal.JourneySchemaResponse {
    public enum Document: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case body
        case overrides
        case patch
        case mergedNode
        case other(String)
    }
}
