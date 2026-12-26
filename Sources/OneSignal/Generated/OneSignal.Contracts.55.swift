public import Coder
public import IETF_RFC_3339
public import OneSignal_Types

extension OneSignal.Path.App.EmailAnalytics {
    public struct ProviderMetricsTimeseries: Sendable {
        package let contract: OneSignalContracts.API
        package let appId: String
    }
}

extension OneSignal.Path.App.EmailAnalytics {
    public var providerMetricsTimeseries: OneSignal.Path.App.EmailAnalytics.ProviderMetricsTimeseries { .init(contract: contract, appId: appId) }
}

extension OneSignal.Path.App.EmailAnalytics.ProviderMetricsTimeseries {
    public func get(
        domain: String,
        start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        granularity: OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Request.GetQuery.Granularity,
        providers: [String]? = nil
    ) async throws(OneSignal.Failure) -> OneSignal.EmailProviderMetricsTimeseriesResponse {
        try await self.contract.apps.emailAnalytics.providerMetricsTimeseries.get(
            appId: self.appId,
            OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Request.GetQuery(domain: domain, start: start, end: end, granularity: granularity, providers: providers)
        )
    }
}
