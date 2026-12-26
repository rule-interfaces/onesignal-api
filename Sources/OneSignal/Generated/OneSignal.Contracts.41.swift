public import Coder
public import IETF_RFC_3339
public import OneSignal_Types

extension OneSignal.Path {
    public struct Apps: Sendable {
        package let contract: OneSignalContracts.API
    }
}

extension OneSignal.Path {
    public var apps: OneSignal.Path.Apps { .init(contract: contract) }
}

extension OneSignal.Path.Apps {
    public func list() async throws(OneSignal.Failure) -> [OneSignal.App] { try await self.contract.apps.list() }

    public func create(
        id: String? = nil,
        name: String? = nil,
        players: Int64? = nil,
        messageablePlayers: Int64? = nil,
        updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        androidGcmSenderId: String? = nil,
        gcmKey: String? = nil,
        chromeWebOrigin: String? = nil,
        chromeKey: String? = nil,
        chromeWebDefaultNotificationIcon: String? = nil,
        chromeWebSubDomain: String? = nil,
        apnsEnv: OneSignalContracts.API.Apps.Request.Create.ApnsEnv? = nil,
        apnsP12: String? = nil,
        apnsP12Password: String? = nil,
        apnsCertificates: String? = nil,
        safariApnsCertificates: String? = nil,
        safariApnsP12: String? = nil,
        safariApnsP12Password: String? = nil,
        apnsKeyId: String? = nil,
        apnsTeamId: String? = nil,
        apnsBundleId: String? = nil,
        apnsP8: String? = nil,
        safariSiteOrigin: String? = nil,
        safariPushId: String? = nil,
        safariIcon1616: String? = nil,
        safariIcon3232: String? = nil,
        safariIcon6464: String? = nil,
        safariIcon128128: String? = nil,
        safariIcon256256: String? = nil,
        siteName: String? = nil,
        basicAuthKey: String? = nil,
        organizationId: String? = nil,
        additionalDataIsRootPayload: Bool? = nil
    ) async throws(OneSignal.Failure) -> OneSignal.App {
        try await self.contract.apps.create(
            OneSignalContracts.API.Apps.Request.Create(
                id: id,
                name: name,
                players: players,
                messageablePlayers: messageablePlayers,
                updatedAt: updatedAt,
                createdAt: createdAt,
                androidGcmSenderId: androidGcmSenderId,
                gcmKey: gcmKey,
                chromeWebOrigin: chromeWebOrigin,
                chromeKey: chromeKey,
                chromeWebDefaultNotificationIcon: chromeWebDefaultNotificationIcon,
                chromeWebSubDomain: chromeWebSubDomain,
                apnsEnv: apnsEnv,
                apnsP12: apnsP12,
                apnsP12Password: apnsP12Password,
                apnsCertificates: apnsCertificates,
                safariApnsCertificates: safariApnsCertificates,
                safariApnsP12: safariApnsP12,
                safariApnsP12Password: safariApnsP12Password,
                apnsKeyId: apnsKeyId,
                apnsTeamId: apnsTeamId,
                apnsBundleId: apnsBundleId,
                apnsP8: apnsP8,
                safariSiteOrigin: safariSiteOrigin,
                safariPushId: safariPushId,
                safariIcon1616: safariIcon1616,
                safariIcon3232: safariIcon3232,
                safariIcon6464: safariIcon6464,
                safariIcon128128: safariIcon128128,
                safariIcon256256: safariIcon256256,
                siteName: siteName,
                basicAuthKey: basicAuthKey,
                organizationId: organizationId,
                additionalDataIsRootPayload: additionalDataIsRootPayload
            )
        )
    }
}
