public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomEvent: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var externalId: String?
        public var onesignalId: String?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var payload: JSON?

        public init(name: String, externalId: String? = nil, onesignalId: String? = nil, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, payload: JSON? = nil) {
            self.name = name
            self.externalId = externalId
            self.onesignalId = onesignalId
            self.timestamp = timestamp
            self.payload = payload
        }
    }
}
