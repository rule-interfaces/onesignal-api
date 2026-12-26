public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OneSignal_Types

extension OneSignalContracts.API.Apps.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func get(appId: String) async throws(OneSignal.Failure) -> OneSignal.ApiKeyTokensListResponse
            func create(appId: String, _ request: OneSignalContracts.API.Apps.Auth.Tokens.Request.Create) async throws(OneSignal.Failure) -> OneSignal.CreateApiKeyResponse
            func update(appId: String, tokenId: String, _ request: OneSignalContracts.API.Apps.Auth.Tokens.Request.Update) async throws(OneSignal.Failure) -> JSON
            func delete(appId: String, tokenId: String) async throws(OneSignal.Failure) -> JSON
            func rotate(appId: String, tokenId: String) async throws(OneSignal.Failure) -> OneSignal.CreateApiKeyResponse
        }
    }
}

extension OneSignalContracts.API.Apps.Auth.Tokens: HTTP.Interface {}

extension OneSignalContracts.API.Apps.Auth.Tokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apps"
        \.appId
        "auth/tokens"
    }
}

extension OneSignalContracts.API.Apps.Auth.Tokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apps"
        \.appId
        "auth/tokens"
        HTTP.Body.json(OneSignalContracts.API.Apps.Auth.Tokens.Request.Create.self)
    }
}

extension OneSignalContracts.API.Apps.Auth.Tokens.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apps"
        \.appId
        "auth/tokens"
        \.tokenId
        HTTP.Body.json(OneSignalContracts.API.Apps.Auth.Tokens.Request.Update.self)
    }
}

extension OneSignalContracts.API.Apps.Auth.Tokens.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apps"
        \.appId
        "auth/tokens"
        \.tokenId
    }
}

extension OneSignalContracts.API.Apps.Auth.Tokens.Rotate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apps"
        \.appId
        "auth/tokens"
        \.tokenId
        "rotate"
    }
}

extension OneSignalContracts.API.Apps.Auth.Tokens {
    public enum Request {}
}

extension OneSignalContracts.API.Apps.Auth.Tokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var ipAllowlistMode: OneSignalContracts.API.Apps.Auth.Tokens.Request.Create.IpAllowlistMode?
        public var ipAllowlist: [String]?

        public init(name: String? = nil, ipAllowlistMode: OneSignalContracts.API.Apps.Auth.Tokens.Request.Create.IpAllowlistMode? = nil, ipAllowlist: [String]? = nil) {
            self.name = name
            self.ipAllowlistMode = ipAllowlistMode
            self.ipAllowlist = ipAllowlist
        }
    }
}

extension OneSignalContracts.API.Apps.Auth.Tokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var ipAllowlistMode: OneSignalContracts.API.Apps.Auth.Tokens.Request.Update.IpAllowlistMode?
        public var ipAllowlist: [String]?

        public init(name: String? = nil, ipAllowlistMode: OneSignalContracts.API.Apps.Auth.Tokens.Request.Update.IpAllowlistMode? = nil, ipAllowlist: [String]? = nil) {
            self.name = name
            self.ipAllowlistMode = ipAllowlistMode
            self.ipAllowlist = ipAllowlist
        }
    }
}

extension OneSignalContracts.API.Apps.Auth.Tokens.Request.Create.IpAllowlistMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "explicit": .explicit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .explicit: "explicit"
        case .other(let value): value
        }
    }
}

extension OneSignalContracts.API.Apps.Auth.Tokens.Request.Create {
    public enum IpAllowlistMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case explicit
        case other(String)
    }
}

extension OneSignalContracts.API.Apps.Auth.Tokens.Request.Update.IpAllowlistMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "explicit": .explicit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .explicit: "explicit"
        case .other(let value): value
        }
    }
}

extension OneSignalContracts.API.Apps.Auth.Tokens.Request.Update {
    public enum IpAllowlistMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case explicit
        case other(String)
    }
}
