extension OneSignal.Path {
    public struct Template: Sendable {
        let contract: OneSignal.API
        let templateId: String
        public func get(appId: String) async throws(OneSignal.Failure) -> OneSignal.TemplateResource {
            try await self.contract.templates.get(templateId: self.templateId, OneSignal.API.Templates.Request.GetTemplateIdQuery(appId: appId))
        }
        public func update(_ query: OneSignal.API.Templates.Request.UpdateQuery, _ request: OneSignal.API.Templates.Request.Update) async throws(OneSignal.Failure) -> OneSignal.TemplateResource {
            try await self.contract.templates.update(templateId: self.templateId, query, request)
        }
        public func delete(appId: String) async throws(OneSignal.Failure) -> OneSignal.GenericSuccessBoolResponse {
            try await self.contract.templates.delete(templateId: self.templateId, OneSignal.API.Templates.Request.DeleteQuery(appId: appId))
        }
        public func copyToApp(
            _ query: OneSignal.API.Templates.Request.CopyToAppQuery,
            _ request: OneSignal.API.Templates.Request.CopyToApp
        ) async throws(OneSignal.Failure) -> OneSignal.TemplateResource { try await self.contract.templates.copyToApp(templateId: self.templateId, query, request) }
    }
}
