public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyTokensListResponse: Hashable, Sendable, JSON.Coded {
        public var tokens: [OneSignal.ApiKeyToken]?

        public init(tokens: [OneSignal.ApiKeyToken]? = nil) {
            self.tokens = tokens
        }
    }
}
