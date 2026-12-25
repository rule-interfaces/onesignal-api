public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplatesListResponse: Hashable, Sendable, JSON.Coded {
        public var templates: [OneSignal.TemplateResource]?

        public init(templates: [OneSignal.TemplateResource]? = nil) {
            self.templates = templates
        }
    }
}
