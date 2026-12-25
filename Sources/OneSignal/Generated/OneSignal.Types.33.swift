public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyStats: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var started: Int64?
        public var completed: Int64?
        public var exitedEarly: Int64?
        public var nodes: [String: OneSignal.JourneyNodeStats]?
        public var branches: [String: OneSignal.JourneyBranchStats]?

        public init(
            id: String? = nil,
            started: Int64? = nil,
            completed: Int64? = nil,
            exitedEarly: Int64? = nil,
            nodes: [String: OneSignal.JourneyNodeStats]? = nil,
            branches: [String: OneSignal.JourneyBranchStats]? = nil
        ) {
            self.id = id
            self.started = started
            self.completed = completed
            self.exitedEarly = exitedEarly
            self.nodes = nodes
            self.branches = branches
        }
    }
}
