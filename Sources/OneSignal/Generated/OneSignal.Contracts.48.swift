extension OneSignal.Path {
    public struct Organization: Sendable {
        let contract: OneSignal.API
        let organizationId: String
        public var auditLogs: OneSignal.Path.Organization.AuditLogs { .init(contract: contract, organizationId: organizationId) }

        public struct AuditLogs: Sendable {
            let contract: OneSignal.API
            let organizationId: String
            public func get(
                startTime: String? = nil,
                endTime: String? = nil,
                cursor: String? = nil,
                limit: Int64? = nil,
                appIds: [String]? = nil,
                actions: [String]? = nil,
                actorIds: [String]? = nil,
                actorEmails: [String]? = nil,
                targetTypes: [String]? = nil,
                targetIds: [String]? = nil,
                ipAddresses: [String]? = nil
            ) async throws(OneSignal.Failure) -> OneSignal.ListAuditLogsSuccessResponse {
                try await self.contract.organizations.auditLogs.get(
                    organizationId: self.organizationId,
                    OneSignal.API.Organizations.AuditLogs.Request.GetQuery(
                        startTime: startTime,
                        endTime: endTime,
                        cursor: cursor,
                        limit: limit,
                        appIds: appIds,
                        actions: actions,
                        actorIds: actorIds,
                        actorEmails: actorEmails,
                        targetTypes: targetTypes,
                        targetIds: targetIds,
                        ipAddresses: ipAddresses
                    )
                )
            }
        }
    }
}
