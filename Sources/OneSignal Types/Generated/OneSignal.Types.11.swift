public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationHistorySuccessResponse: Hashable, Sendable, JSON.Coded {
        public var success: Bool?
        public var destinationUrl: String?

        public init(success: Bool? = nil, destinationUrl: String? = nil) {
            self.success = success
            self.destinationUrl = destinationUrl
        }
    }
}
