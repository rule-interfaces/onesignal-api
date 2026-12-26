import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OneSignal_Types

extension OneSignalContracts.API.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Segments: Segments.Interface, Sendable {
        public protocol Interface {
            func list(appId: String, _ query: OneSignalContracts.API.Apps.Segments.Request.ListQuery) async throws(OneSignal.Failure) -> OneSignal.GetSegmentsSuccessResponse
            func create(appId: String, _ request: OneSignalContracts.API.Apps.Segments.Request.Create) async throws(OneSignal.Failure) -> OneSignal.CreateSegmentSuccessResponse
            func get(appId: String, segmentId: String, _ query: OneSignalContracts.API.Apps.Segments.Request.GetQuery) async throws(OneSignal.Failure) -> OneSignal.GetSegmentSuccessResponse
            func update(appId: String, segmentId: String, _ request: OneSignalContracts.API.Apps.Segments.Request.Update) async throws(OneSignal.Failure) -> OneSignal.UpdateSegmentSuccessResponse
            func delete(appId: String, segmentId: String) async throws(OneSignal.Failure) -> OneSignal.GenericSuccessBoolResponse
        }
    }
}

extension OneSignalContracts.API.Apps.Segments: HTTP.Interface {}

extension OneSignalContracts.API.Apps.Segments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apps"
        \.appId
        "segments"
        HTTP.Query.form(OneSignalContracts.API.Apps.Segments.Request.ListQuery.self)
    }
}

extension OneSignalContracts.API.Apps.Segments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apps"
        \.appId
        "segments"
        HTTP.Body.json(OneSignalContracts.API.Apps.Segments.Request.Create.self)
    }
}

extension OneSignalContracts.API.Apps.Segments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apps"
        \.appId
        "segments"
        \.segmentId
        HTTP.Query.form(OneSignalContracts.API.Apps.Segments.Request.GetQuery.self)
    }
}

extension OneSignalContracts.API.Apps.Segments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apps"
        \.appId
        "segments"
        \.segmentId
        HTTP.Body.json(OneSignalContracts.API.Apps.Segments.Request.Update.self)
    }
}

extension OneSignalContracts.API.Apps.Segments.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apps"
        \.appId
        "segments"
        \.segmentId
    }
}

extension OneSignalContracts.API.Apps.Segments {
    public enum Request {}
}

extension OneSignalContracts.API.Apps.Segments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?

        public init(offset: Int64? = nil, limit: Int64? = nil) {
            self.offset = offset
            self.limit = limit
        }
    }
}

extension OneSignalContracts.API.Apps.Segments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var filters: [OneSignal.FilterExpression]
        public var id: String?

        public init(name: String, filters: [OneSignal.FilterExpression], id: String? = nil) {
            self.name = name
            self.filters = filters
            self.id = id
        }
    }
}

extension OneSignalContracts.API.Apps.Segments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("include-segment-detail")
        public var includeSegmentDetail: Bool?

        public init(includeSegmentDetail: Bool? = nil) {
            self.includeSegmentDetail = includeSegmentDetail
        }
    }
}

extension OneSignalContracts.API.Apps.Segments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var filters: [OneSignal.FilterExpression]?

        public init(name: String, description: String? = nil, filters: [OneSignal.FilterExpression]? = nil) {
            self.name = name
            self.description = description
            self.filters = filters
        }
    }
}
