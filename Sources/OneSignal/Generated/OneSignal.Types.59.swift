public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportSubscriptionsSuccessResponse: Hashable, Sendable, JSON.Coded {
        public var csvFileUrl: String?

        public init(csvFileUrl: String? = nil) {
            self.csvFileUrl = csvFileUrl
        }
    }
}
