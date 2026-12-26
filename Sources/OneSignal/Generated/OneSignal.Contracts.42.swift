public import OneSignal_Types

extension OneSignal.Path {
    public struct Templates: Sendable {
        package let contract: OneSignalContracts.API
    }
}

extension OneSignal.Path {
    public var templates: OneSignal.Path.Templates { .init(contract: contract) }
}

extension OneSignal.Path.Templates {
    public func get(
        appId: String,
        limit: Int64? = nil,
        offset: Int64? = nil,
        channel: OneSignalContracts.API.Templates.Request.GetQuery.Channel? = nil,
        name: String? = nil
    ) async throws(OneSignal.Failure) -> OneSignal.TemplatesListResponse {
        try await self.contract.templates.get(OneSignalContracts.API.Templates.Request.GetQuery(appId: appId, limit: limit, offset: offset, channel: channel, name: name))
    }

    public func create(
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
    ) async throws(OneSignal.Failure) -> OneSignal.TemplateResource {
        try await self.contract.templates.create(
            OneSignalContracts.API.Templates.Request.Create(
                appId: appId,
                name: name,
                contents: contents,
                headings: headings,
                subtitle: subtitle,
                isEmail: isEmail,
                emailSubject: emailSubject,
                emailBody: emailBody,
                emailBcc: emailBcc,
                isSMS: isSMS,
                dynamicContent: dynamicContent
            )
        )
    }
}
