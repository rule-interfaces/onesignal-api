public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Purchase: Hashable, Sendable, JSON.Coded {
        public var sku: String
        public var amount: String
        public var iso: String
        public var count: Int64?

        public init(sku: String, amount: String, iso: String, count: Int64? = nil) {
            self.sku = sku
            self.amount = amount
            self.iso = iso
            self.count = count
        }
    }
}
