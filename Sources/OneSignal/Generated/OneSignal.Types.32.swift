public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateApiKeyResponse: Hashable, Sendable, JSON.Coded {
        public var tokenId: String?
        public var formattedToken: String?

        public init(tokenId: String? = nil, formattedToken: String? = nil) {
            self.tokenId = tokenId
            self.formattedToken = formattedToken
        }
    }
}
