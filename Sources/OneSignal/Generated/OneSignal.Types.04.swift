public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Button: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var text: String?
        public var icon: String?

        public init(id: String, text: String? = nil, icon: String? = nil) {
            self.id = id
            self.text = text
            self.icon = icon
        }
    }
}
