public import JSON

extension OneSignal {
    public enum FilterExpression: Hashable, Sendable, JSON.Coded {
        indirect case filter(OneSignal.Filter)
        indirect case `operator`(OneSignal.Operator)
        case other(JSON)
    }
}

extension OneSignal.FilterExpression {
    public static var coder: OneSignal.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .filter(try OneSignal.Filter.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .`operator`(try OneSignal.Operator.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .filter(let value): try OneSignal.Filter.coder.json(value)
                case .`operator`(let value): try OneSignal.Operator.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
