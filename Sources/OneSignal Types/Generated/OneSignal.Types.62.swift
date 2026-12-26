public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailWarmUpStage: Hashable, Sendable, JSON.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var quota: Int64
        public var acked: Bool?

        public init(start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, quota: Int64, acked: Bool? = nil) {
            self.start = start
            self.end = end
            self.quota = quota
            self.acked = acked
        }
    }
}
