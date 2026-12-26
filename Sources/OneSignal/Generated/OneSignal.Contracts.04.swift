import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import OneSignal_Types

extension OneSignalContracts.API.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Outcomes: Outcomes.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, _ query: OneSignalContracts.API.Apps.Outcomes.Request.GetQuery) async throws(OneSignal.Failure) -> OneSignal.OutcomesData
        }
    }
}

extension OneSignalContracts.API.Apps.Outcomes: HTTP.Interface {}

extension OneSignalContracts.API.Apps.Outcomes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apps"
        \.appId
        "outcomes"
        HTTP.Query.form(OneSignalContracts.API.Apps.Outcomes.Request.GetQuery.self)
    }
}

extension OneSignalContracts.API.Apps.Outcomes {
    public enum Request {}
}

extension OneSignalContracts.API.Apps.Outcomes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var outcomeNames: String
        @Named("outcome_names[]")
        public var outcomeNames2: String?
        public var outcomeTimeRange: String?
        public var outcomePlatforms: String?
        public var outcomeAttribution: String?

        public init(outcomeNames: String, outcomeNames2: String? = nil, outcomeTimeRange: String? = nil, outcomePlatforms: String? = nil, outcomeAttribution: String? = nil) {
            self.outcomeNames = outcomeNames
            self.outcomeNames2 = outcomeNames2
            self.outcomeTimeRange = outcomeTimeRange
            self.outcomePlatforms = outcomePlatforms
            self.outcomeAttribution = outcomeAttribution
        }
    }
}
