public import OneSignal_Types

extension OneSignal.Path {
    public struct Template: Sendable {
        package let contract: OneSignalContracts.API
        package let templateId: String
    }
}

extension OneSignal.Path {
    public func template(_ templateId: String) -> OneSignal.Path.Template { .init(contract: contract, templateId: templateId) }
}

extension OneSignal.Path.Template {
    public func get(appId: String) async throws(OneSignal.Failure) -> OneSignal.TemplateResource {
        try await self.contract.templates.get(templateId: self.templateId, OneSignalContracts.API.Templates.Request.GetTemplateIdQuery(appId: appId))
    }

    public func update(
        _ query: OneSignalContracts.API.Templates.Request.UpdateQuery,
        _ request: OneSignalContracts.API.Templates.Request.Update
    ) async throws(OneSignal.Failure) -> OneSignal.TemplateResource {
        try await self.contract.templates.update(templateId: self.templateId, query, request)
    }

    public func delete(appId: String) async throws(OneSignal.Failure) -> OneSignal.GenericSuccessBoolResponse {
        try await self.contract.templates.delete(templateId: self.templateId, OneSignalContracts.API.Templates.Request.DeleteQuery(appId: appId))
    }

    public func copyToApp(
        _ query: OneSignalContracts.API.Templates.Request.CopyToAppQuery,
        _ request: OneSignalContracts.API.Templates.Request.CopyToApp
    ) async throws(OneSignal.Failure) -> OneSignal.TemplateResource {
        try await self.contract.templates.copyToApp(templateId: self.templateId, query, request)
    }
}
