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

extension OneSignalContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OneSignalContracts.API.Templates.Request.GetQuery) async throws(OneSignal.Failure) -> OneSignal.TemplatesListResponse
            func create(_ request: OneSignalContracts.API.Templates.Request.Create) async throws(OneSignal.Failure) -> OneSignal.TemplateResource
            func get(templateId: String, _ query: OneSignalContracts.API.Templates.Request.GetTemplateIdQuery) async throws(OneSignal.Failure) -> OneSignal.TemplateResource
            func update(
                templateId: String,
                _ query: OneSignalContracts.API.Templates.Request.UpdateQuery,
                _ request: OneSignalContracts.API.Templates.Request.Update
            ) async throws(OneSignal.Failure) -> OneSignal.TemplateResource
            func delete(templateId: String, _ query: OneSignalContracts.API.Templates.Request.DeleteQuery) async throws(OneSignal.Failure) -> OneSignal.GenericSuccessBoolResponse
            func copyToApp(
                templateId: String,
                _ query: OneSignalContracts.API.Templates.Request.CopyToAppQuery,
                _ request: OneSignalContracts.API.Templates.Request.CopyToApp
            ) async throws(OneSignal.Failure) -> OneSignal.TemplateResource
        }
    }
}

extension OneSignalContracts.API.Templates: HTTP.Interface {}

extension OneSignalContracts.API.Templates.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "templates"
        HTTP.Query.form(OneSignalContracts.API.Templates.Request.GetQuery.self)
    }
}

extension OneSignalContracts.API.Templates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "templates"
        HTTP.Body.json(OneSignalContracts.API.Templates.Request.Create.self)
    }
}

extension OneSignalContracts.API.Templates.GetTemplateId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "templates"
        \.templateId
        HTTP.Query.form(OneSignalContracts.API.Templates.Request.GetTemplateIdQuery.self)
    }
}

extension OneSignalContracts.API.Templates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "templates"
        \.templateId
        HTTP.Query.form(OneSignalContracts.API.Templates.Request.UpdateQuery.self)
        HTTP.Body.json(OneSignalContracts.API.Templates.Request.Update.self)
    }
}

extension OneSignalContracts.API.Templates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "templates"
        \.templateId
        HTTP.Query.form(OneSignalContracts.API.Templates.Request.DeleteQuery.self)
    }
}

extension OneSignalContracts.API.Templates.CopyToApp: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "templates"
        \.templateId
        "copy_to_app"
        HTTP.Query.form(OneSignalContracts.API.Templates.Request.CopyToAppQuery.self)
        HTTP.Body.json(OneSignalContracts.API.Templates.Request.CopyToApp.self)
    }
}

extension OneSignalContracts.API.Templates {
    public enum Request {}
}

extension OneSignalContracts.API.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var appId: String
        public var limit: Int64?
        public var offset: Int64?
        public var channel: OneSignalContracts.API.Templates.Request.GetQuery.Channel?
        public var name: String?

        public init(appId: String, limit: Int64? = nil, offset: Int64? = nil, channel: OneSignalContracts.API.Templates.Request.GetQuery.Channel? = nil, name: String? = nil) {
            self.appId = appId
            self.limit = limit
            self.offset = offset
            self.channel = channel
            self.name = name
        }
    }
}

extension OneSignalContracts.API.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var appId: String
        public var name: String
        public var contents: OneSignal.LanguageStringMap
        public var headings: OneSignal.LanguageStringMap?
        public var subtitle: OneSignal.LanguageStringMap?
        @Named("isEmail")
        public var isEmail: Bool?
        public var emailSubject: String?
        public var emailBody: String?
        public var emailBcc: [String]?
        @Named("isSMS")
        public var isSMS: Bool?
        public var dynamicContent: String?

        public init(
            appId: String,
            name: String,
            contents: OneSignal.LanguageStringMap,
            headings: OneSignal.LanguageStringMap? = nil,
            subtitle: OneSignal.LanguageStringMap? = nil,
            isEmail: Bool? = nil,
            emailSubject: String? = nil,
            emailBody: String? = nil,
            emailBcc: [String]? = nil,
            isSMS: Bool? = nil,
            dynamicContent: String? = nil
        ) {
            self.appId = appId
            self.name = name
            self.contents = contents
            self.headings = headings
            self.subtitle = subtitle
            self.isEmail = isEmail
            self.emailSubject = emailSubject
            self.emailBody = emailBody
            self.emailBcc = emailBcc
            self.isSMS = isSMS
            self.dynamicContent = dynamicContent
        }
    }
}

extension OneSignalContracts.API.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetTemplateIdQuery: Hashable, Sendable, Form.Coded {
        public var appId: String

        public init(appId: String) {
            self.appId = appId
        }
    }
}

extension OneSignalContracts.API.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var appId: String

        public init(appId: String) {
            self.appId = appId
        }
    }
}

extension OneSignalContracts.API.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var contents: OneSignal.LanguageStringMap?
        public var headings: OneSignal.LanguageStringMap?
        public var subtitle: OneSignal.LanguageStringMap?
        @Named("isEmail")
        public var isEmail: Bool?
        public var emailSubject: String?
        public var emailBody: String?
        public var emailBcc: [String]?
        @Named("isSMS")
        public var isSMS: Bool?
        public var dynamicContent: String?

        public init(
            name: String? = nil,
            contents: OneSignal.LanguageStringMap? = nil,
            headings: OneSignal.LanguageStringMap? = nil,
            subtitle: OneSignal.LanguageStringMap? = nil,
            isEmail: Bool? = nil,
            emailSubject: String? = nil,
            emailBody: String? = nil,
            emailBcc: [String]? = nil,
            isSMS: Bool? = nil,
            dynamicContent: String? = nil
        ) {
            self.name = name
            self.contents = contents
            self.headings = headings
            self.subtitle = subtitle
            self.isEmail = isEmail
            self.emailSubject = emailSubject
            self.emailBody = emailBody
            self.emailBcc = emailBcc
            self.isSMS = isSMS
            self.dynamicContent = dynamicContent
        }
    }
}

extension OneSignalContracts.API.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var appId: String

        public init(appId: String) {
            self.appId = appId
        }
    }
}

extension OneSignalContracts.API.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CopyToAppQuery: Hashable, Sendable, Form.Coded {
        public var appId: String

        public init(appId: String) {
            self.appId = appId
        }
    }
}

extension OneSignalContracts.API.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CopyToApp: Hashable, Sendable, JSON.Coded {
        public var targetAppId: String

        public init(targetAppId: String) {
            self.targetAppId = targetAppId
        }
    }
}

extension OneSignalContracts.API.Templates.Request.GetQuery.Channel {
    public var description: String { rawValue }
}

extension OneSignalContracts.API.Templates.Request.GetQuery {
    public enum Channel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case push
        case email
        case sms
    }
}
