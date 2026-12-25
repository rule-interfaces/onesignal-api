public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebButton: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var text: String?
        public var icon: String?
        public var url: String?

        public init(id: String, text: String? = nil, icon: String? = nil, url: String? = nil) {
            self.id = id
            self.text = text
            self.icon = icon
            self.url = url
        }
    }
}
