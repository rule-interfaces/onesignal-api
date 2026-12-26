public import Coder
public import IETF_RFC_3339
public import OneSignal_Types

extension OneSignal.Path.App.EmailAnalytics {
    public struct ProviderMetrics: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
    }
}

extension OneSignal.Path.App.EmailAnalytics {
    public var providerMetrics: OneSignal.Path.App.EmailAnalytics.ProviderMetrics { .init(contract: contract, appId: appId) }
}

extension OneSignal.Path.App.EmailAnalytics.ProviderMetrics {
    public func get(
        domain: String,
        start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
    ) async throws(OneSignal.Failure) -> OneSignal.EmailProviderMetricsResponse {
        try await self.contract.apps.emailAnalytics.providerMetrics.get(
            appId: self.appId,
            OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetrics.Request.GetQuery(domain: domain, start: start, end: end)
        )
    }
}
