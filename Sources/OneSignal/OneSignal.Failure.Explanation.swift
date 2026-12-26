public import JSON
public import JSON_Macros
public import OneSignal_Types

extension OneSignal.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var errors: JSON?

        public init(errors: JSON? = nil) {
            self.errors = errors
        }
    }
}

extension OneSignal.Failure.Explanation {
    public var reason: String? {
        guard let errors else { return nil }
        guard let first = errors.array?.first else { return Self.text(errors) }
        return Self.text(first.isObject ? first["title"] : first)
    }

    private static func text(_ json: JSON) -> String? {
        do throws(JSON.Error) {
            return try String.coder.parse(json: json)
        } catch {
            return nil
        }
    }
}
