public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PropertiesBody: Hashable, Sendable, JSON.Coded {
        public var properties: OneSignal.PropertiesObject?

        public init(properties: OneSignal.PropertiesObject? = nil) {
            self.properties = properties
        }
    }
}
