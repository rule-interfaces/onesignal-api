public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartLiveActivitySuccessResponse: Hashable, Sendable, JSON.Coded {
        public var notificationId: String?

        public init(notificationId: String? = nil) {
            self.notificationId = notificationId
        }
    }
}
