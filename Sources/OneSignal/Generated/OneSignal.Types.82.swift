public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InAppMessageTriggerSet: Hashable, Sendable, JSON.Coded {
        public var conditions: [OneSignal.InAppMessageTriggerCondition]
        public var id: String?

        public init(conditions: [OneSignal.InAppMessageTriggerCondition], id: String? = nil) {
            self.conditions = conditions
            self.id = id
        }
    }
}
