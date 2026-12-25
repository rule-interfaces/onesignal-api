public import Form
public import JSON

extension OneSignal.Path {
    public struct App: Sendable {
        let contract: OneSignal.API
        let appId: String
        public var segments: OneSignal.Path.App.Segments { .init(contract: contract, appId: appId) }
        public var outcomes: OneSignal.Path.App.Outcomes { .init(contract: contract, appId: appId) }
        public var emailAnalytics: OneSignal.Path.App.EmailAnalytics { .init(contract: contract, appId: appId) }
        public var activities: OneSignal.Path.App.Activities { .init(contract: contract, appId: appId) }
        public var liveActivities: OneSignal.Path.App.LiveActivities { .init(contract: contract, appId: appId) }
        public var users: OneSignal.Path.App.Users { .init(contract: contract, appId: appId) }
        public var subscriptions: OneSignal.Path.App.Subscriptions { .init(contract: contract, appId: appId) }
        public var subscriptionsByToken: OneSignal.Path.App.SubscriptionsByToken { .init(contract: contract, appId: appId) }
        public var notifications: OneSignal.Path.App.Notifications { .init(contract: contract, appId: appId) }
        public var auth: OneSignal.Path.App.Auth { .init(contract: contract, appId: appId) }
        public var journeys: OneSignal.Path.App.Journeys { .init(contract: contract, appId: appId) }
        public var inAppMessages: OneSignal.Path.App.InAppMessages { .init(contract: contract, appId: appId) }
        public func segment(_ segmentId: String) -> OneSignal.Path.App.Segment { .init(contract: contract, appId: appId, segmentId: segmentId) }
        public func activity(_ activityId: String) -> OneSignal.Path.App.Activity { .init(contract: contract, appId: appId, activityId: activityId) }
        public func subscription(_ subscriptionId: String) -> OneSignal.Path.App.Subscription { .init(contract: contract, appId: appId, subscriptionId: subscriptionId) }
        public func token(_ tokenType: String, _ token: String) -> OneSignal.Path.App.Token { .init(contract: contract, appId: appId, tokenType: tokenType, token: token) }
        public func notification(_ notificationId: String) -> OneSignal.Path.App.Notification { .init(contract: contract, appId: appId, notificationId: notificationId) }
        public func journey(_ journeyId: String) -> OneSignal.Path.App.Journey { .init(contract: contract, appId: appId, journeyId: journeyId) }
        public func inAppMessage(_ inAppMessageId: String) -> OneSignal.Path.App.InAppMessage { .init(contract: contract, appId: appId, inAppMessageId: inAppMessageId) }
        public func get() async throws(OneSignal.Failure) -> OneSignal.App { try await self.contract.apps.get(appId: self.appId) }
        public func replace(
            id: String? = nil,
            name: String? = nil,
            players: Int64? = nil,
            messageablePlayers: Int64? = nil,
            updatedAt: String? = nil,
            createdAt: String? = nil,
            androidGcmSenderId: String? = nil,
            gcmKey: String? = nil,
            chromeWebOrigin: String? = nil,
            chromeKey: String? = nil,
            chromeWebDefaultNotificationIcon: String? = nil,
            chromeWebSubDomain: String? = nil,
            apnsEnv: OneSignal.API.Apps.Request.Replace.ApnsEnv? = nil,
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
            try await self.contract.apps.replace(
                appId: self.appId,
                OneSignal.API.Apps.Request.Replace(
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
        public func customEvents(events: [OneSignal.CustomEvent]) async throws(OneSignal.Failure) -> JSON {
            try await self.contract.apps.customEvents(appId: self.appId, OneSignal.API.Apps.Request.CustomEvents(events: events))
        }

        public struct Segments: Sendable {
            let contract: OneSignal.API
            let appId: String
            public func list(offset: Int64? = nil, limit: Int64? = nil) async throws(OneSignal.Failure) -> OneSignal.GetSegmentsSuccessResponse {
                try await self.contract.apps.segments.list(appId: self.appId, OneSignal.API.Apps.Segments.Request.ListQuery(offset: offset, limit: limit))
            }
            public func create(name: String, filters: [OneSignal.FilterExpression], id: String? = nil) async throws(OneSignal.Failure) -> OneSignal.CreateSegmentSuccessResponse {
                try await self.contract.apps.segments.create(appId: self.appId, OneSignal.API.Apps.Segments.Request.Create(name: name, filters: filters, id: id))
            }
        }

        public struct Outcomes: Sendable {
            let contract: OneSignal.API
            let appId: String
            public func get(
                outcomeNames: String,
                outcomeNamesValue: String? = nil,
                outcomeTimeRange: String? = nil,
                outcomePlatforms: String? = nil,
                outcomeAttribution: String? = nil
            ) async throws(OneSignal.Failure) -> OneSignal.OutcomesData {
                try await self.contract.apps.outcomes.get(
                    appId: self.appId,
                    OneSignal.API.Apps.Outcomes.Request.GetQuery(
                        outcomeNames: outcomeNames,
                        outcomeNamesValue: outcomeNamesValue,
                        outcomeTimeRange: outcomeTimeRange,
                        outcomePlatforms: outcomePlatforms,
                        outcomeAttribution: outcomeAttribution
                    )
                )
            }
        }

        public struct EmailAnalytics: Sendable {
            let contract: OneSignal.API
            let appId: String
            public var deliveryMetrics: OneSignal.Path.App.EmailAnalytics.DeliveryMetrics { .init(contract: contract, appId: appId) }
            public var providerMetrics: OneSignal.Path.App.EmailAnalytics.ProviderMetrics { .init(contract: contract, appId: appId) }
            public var providerMetricsTimeseries: OneSignal.Path.App.EmailAnalytics.ProviderMetricsTimeseries { .init(contract: contract, appId: appId) }

            public struct DeliveryMetrics: Sendable {
                let contract: OneSignal.API
                let appId: String
                public func get() async throws(OneSignal.Failure) -> OneSignal.EmailReputationResponse { try await self.contract.apps.emailAnalytics.deliveryMetrics.get(appId: self.appId) }
            }

            public struct ProviderMetrics: Sendable {
                let contract: OneSignal.API
                let appId: String
                public func get(domain: String, start: String, end: String) async throws(OneSignal.Failure) -> OneSignal.EmailProviderMetricsResponse {
                    try await self.contract.apps.emailAnalytics.providerMetrics.get(
                        appId: self.appId,
                        OneSignal.API.Apps.EmailAnalytics.ProviderMetrics.Request.GetQuery(domain: domain, start: start, end: end)
                    )
                }
            }

            public struct ProviderMetricsTimeseries: Sendable {
                let contract: OneSignal.API
                let appId: String
                public func get(
                    domain: String,
                    start: String,
                    end: String,
                    granularity: OneSignal.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Request.GetQuery.Granularity,
                    providers: [String]? = nil
                ) async throws(OneSignal.Failure) -> OneSignal.EmailProviderMetricsTimeseriesResponse {
                    try await self.contract.apps.emailAnalytics.providerMetricsTimeseries.get(
                        appId: self.appId,
                        OneSignal.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Request.GetQuery(domain: domain, start: start, end: end, granularity: granularity, providers: providers)
                    )
                }
            }
        }

        public struct Activities: Sendable {
            let contract: OneSignal.API
            let appId: String
            public var activity: OneSignal.Path.App.Activities.Activity { .init(contract: contract, appId: appId) }
            public func activityType(_ activityType: String) -> OneSignal.Path.App.Activities.ActivityType { .init(contract: contract, appId: appId, activityType: activityType) }

            public struct Activity: Sendable {
                let contract: OneSignal.API
                let appId: String
            }

            public struct ActivityType: Sendable {
                let contract: OneSignal.API
                let appId: String
                let activityType: String
                public func update(
                    name: String,
                    event: String,
                    activityId: String,
                    eventAttributes: JSON,
                    eventUpdates: JSON,
                    contents: OneSignal.LanguageStringMap,
                    headings: OneSignal.LanguageStringMap,
                    staleDate: Int64? = nil,
                    priority: Int64? = nil,
                    iosRelevanceScore: Double? = nil,
                    idempotencyKey: String? = nil,
                    includeAliases: [String: [String]]? = nil,
                    includeSubscriptionIds: [String]? = nil,
                    includedSegments: [String]? = nil,
                    excludedSegments: [String]? = nil,
                    filters: [OneSignal.FilterExpression]? = nil
                ) async throws(OneSignal.Failure) -> OneSignal.StartLiveActivitySuccessResponse {
                    try await self.contract.apps.activities.activity.update(
                        appId: self.appId,
                        activityType: self.activityType,
                        OneSignal.API.Apps.Activities.Activity.Request.Update(
                            name: name,
                            event: event,
                            activityId: activityId,
                            eventAttributes: eventAttributes,
                            eventUpdates: eventUpdates,
                            contents: contents,
                            headings: headings,
                            staleDate: staleDate,
                            priority: priority,
                            iosRelevanceScore: iosRelevanceScore,
                            idempotencyKey: idempotencyKey,
                            includeAliases: includeAliases,
                            includeSubscriptionIds: includeSubscriptionIds,
                            includedSegments: includedSegments,
                            excludedSegments: excludedSegments,
                            filters: filters
                        )
                    )
                }
            }
        }

        public struct LiveActivities: Sendable {
            let contract: OneSignal.API
            let appId: String
        }

        public struct Users: Sendable {
            let contract: OneSignal.API
            let appId: String
            public var by: OneSignal.Path.App.Users.By { .init(contract: contract, appId: appId) }
            public func alias(_ aliasLabel: String, _ aliasId: String) -> OneSignal.Path.App.Users.Alias { .init(contract: contract, appId: appId, aliasLabel: aliasLabel, aliasId: aliasId) }
            public func callAsFunction(
                properties: OneSignal.PropertiesObject? = nil,
                identity: [String: String]? = nil,
                subscriptions: [OneSignal.Subscription]? = nil
            ) async throws(OneSignal.Failure) -> OneSignal.User {
                try await self.contract.apps.users(appId: self.appId, OneSignal.API.Apps.Users.RequestValues.CallAsFunction(properties: properties, identity: identity, subscriptions: subscriptions))
            }

            public struct By: Sendable {
                let contract: OneSignal.API
                let appId: String
            }

            public struct Alias: Sendable {
                let contract: OneSignal.API
                let appId: String
                let aliasLabel: String
                let aliasId: String
                public var identity: OneSignal.Path.App.Users.Alias.Identity { .init(contract: contract, appId: appId, aliasLabel: aliasLabel, aliasId: aliasId) }
                public func aliasLabelToDelete(_ aliasLabelToDelete: String) -> OneSignal.Path.App.Users.Alias.AliasLabelToDelete {
                    .init(contract: contract, appId: appId, aliasLabel: aliasLabel, aliasId: aliasId, aliasLabelToDelete: aliasLabelToDelete)
                }
                public func get() async throws(OneSignal.Failure) -> OneSignal.User { try await self.contract.apps.users.by.get(appId: self.appId, aliasLabel: self.aliasLabel, aliasId: self.aliasId) }
                public func update(
                    properties: OneSignal.PropertiesObject? = nil,
                    refreshDeviceMetadata: Bool? = nil,
                    deltas: OneSignal.PropertiesDeltas? = nil
                ) async throws(OneSignal.Failure) -> OneSignal.PropertiesBody {
                    try await self.contract.apps.users.by.update(
                        appId: self.appId,
                        aliasLabel: self.aliasLabel,
                        aliasId: self.aliasId,
                        OneSignal.API.Apps.Users.By.Request.Update(properties: properties, refreshDeviceMetadata: refreshDeviceMetadata, deltas: deltas)
                    )
                }
                public func delete() async throws(OneSignal.Failure) { try await self.contract.apps.users.by.delete(appId: self.appId, aliasLabel: self.aliasLabel, aliasId: self.aliasId) }
                public func subscriptions(subscription: OneSignal.Subscription? = nil) async throws(OneSignal.Failure) -> OneSignal.SubscriptionBody {
                    try await self.contract.apps.users.by.subscriptions(
                        appId: self.appId,
                        aliasLabel: self.aliasLabel,
                        aliasId: self.aliasId,
                        OneSignal.API.Apps.Users.By.Request.Subscriptions(subscription: subscription)
                    )
                }

                public struct Identity: Sendable {
                    let contract: OneSignal.API
                    let appId: String
                    let aliasLabel: String
                    let aliasId: String
                    public func get() async throws(OneSignal.Failure) -> OneSignal.UserIdentityBody {
                        try await self.contract.apps.users.by.identity.get(appId: self.appId, aliasLabel: self.aliasLabel, aliasId: self.aliasId)
                    }
                    public func update(identity: [String: String]? = nil) async throws(OneSignal.Failure) -> OneSignal.UserIdentityBody {
                        try await self.contract.apps.users.by.identity.update(
                            appId: self.appId,
                            aliasLabel: self.aliasLabel,
                            aliasId: self.aliasId,
                            OneSignal.API.Apps.Users.By.Identity.Request.Update(identity: identity)
                        )
                    }
                }

                public struct AliasLabelToDelete: Sendable {
                    let contract: OneSignal.API
                    let appId: String
                    let aliasLabel: String
                    let aliasId: String
                    let aliasLabelToDelete: String
                    public func delete() async throws(OneSignal.Failure) -> OneSignal.UserIdentityBody {
                        try await self.contract.apps.users.by.identity.delete(appId: self.appId, aliasLabel: self.aliasLabel, aliasId: self.aliasId, aliasLabelToDelete: self.aliasLabelToDelete)
                    }
                }
            }
        }

        public struct Subscriptions: Sendable {
            let contract: OneSignal.API
            let appId: String
        }

        public struct SubscriptionsByToken: Sendable {
            let contract: OneSignal.API
            let appId: String
        }

        public struct Notifications: Sendable {
            let contract: OneSignal.API
            let appId: String
        }

        public struct Auth: Sendable {
            let contract: OneSignal.API
            let appId: String
            public var tokens: OneSignal.Path.App.Auth.Tokens { .init(contract: contract, appId: appId) }
            public func token(_ tokenId: String) -> OneSignal.Path.App.Auth.Token { .init(contract: contract, appId: appId, tokenId: tokenId) }

            public struct Tokens: Sendable {
                let contract: OneSignal.API
                let appId: String
                public func get() async throws(OneSignal.Failure) -> OneSignal.ApiKeyTokensListResponse { try await self.contract.apps.auth.tokens.get(appId: self.appId) }
                public func create(
                    name: String? = nil,
                    ipAllowlistMode: OneSignal.API.Apps.Auth.Tokens.Request.Create.IpAllowlistMode? = nil,
                    ipAllowlist: [String]? = nil
                ) async throws(OneSignal.Failure) -> OneSignal.CreateApiKeyResponse {
                    try await self.contract.apps.auth.tokens.create(
                        appId: self.appId,
                        OneSignal.API.Apps.Auth.Tokens.Request.Create(name: name, ipAllowlistMode: ipAllowlistMode, ipAllowlist: ipAllowlist)
                    )
                }
            }

            public struct Token: Sendable {
                let contract: OneSignal.API
                let appId: String
                let tokenId: String
                public func update(
                    name: String? = nil,
                    ipAllowlistMode: OneSignal.API.Apps.Auth.Tokens.Request.Update.IpAllowlistMode? = nil,
                    ipAllowlist: [String]? = nil
                ) async throws(OneSignal.Failure) -> JSON {
                    try await self.contract.apps.auth.tokens.update(
                        appId: self.appId,
                        tokenId: self.tokenId,
                        OneSignal.API.Apps.Auth.Tokens.Request.Update(name: name, ipAllowlistMode: ipAllowlistMode, ipAllowlist: ipAllowlist)
                    )
                }
                public func delete() async throws(OneSignal.Failure) -> JSON { try await self.contract.apps.auth.tokens.delete(appId: self.appId, tokenId: self.tokenId) }
                public func rotate() async throws(OneSignal.Failure) -> OneSignal.CreateApiKeyResponse { try await self.contract.apps.auth.tokens.rotate(appId: self.appId, tokenId: self.tokenId) }
            }
        }

        public struct Journeys: Sendable {
            let contract: OneSignal.API
            let appId: String
            public func get(cursor: String? = nil, limit: Int64? = nil) async throws(OneSignal.Failure) -> OneSignal.JourneyListResponse {
                try await self.contract.apps.journeys.get(appId: self.appId, OneSignal.API.Apps.Journeys.Request.GetAppIdQueryQuery(cursor: cursor, limit: limit))
            }
            public func create(
                name: String,
                description: String? = nil,
                audience: OneSignal.JourneyAudience? = nil,
                earlyExit: OneSignal.JourneyEarlyExit? = nil,
                reentryRules: OneSignal.JourneyReentryRules? = nil,
                schedule: OneSignal.JourneySchedule? = nil,
                nodes: [OneSignal.JourneyNode]? = nil
            ) async throws(OneSignal.Failure) -> OneSignal.Journey {
                try await self.contract.apps.journeys.create(
                    appId: self.appId,
                    OneSignal.API.Apps.Journeys.Request.Create(
                        name: name,
                        description: description,
                        audience: audience,
                        earlyExit: earlyExit,
                        reentryRules: reentryRules,
                        schedule: schedule,
                        nodes: nodes
                    )
                )
            }
        }

        public struct InAppMessages: Sendable {
            let contract: OneSignal.API
            let appId: String
            public func get(limit: Int64? = nil, offset: Int64? = nil) async throws(OneSignal.Failure) -> OneSignal.InAppMessageListResponse {
                try await self.contract.apps.inAppMessages.get(appId: self.appId, OneSignal.API.Apps.InAppMessages.Request.GetAppIdQueryQuery(limit: limit, offset: offset))
            }
            public func create(isDraft: Bool, inAppMessage: OneSignal.CreateInAppMessageInput) async throws(OneSignal.Failure) -> OneSignal.InAppMessageIdResponse {
                try await self.contract.apps.inAppMessages.create(appId: self.appId, OneSignal.API.Apps.InAppMessages.Request.Create(isDraft: isDraft, inAppMessage: inAppMessage))
            }
        }

        public struct Segment: Sendable {
            let contract: OneSignal.API
            let appId: String
            let segmentId: String
            public func get(includeSegmentDetail: Bool? = nil) async throws(OneSignal.Failure) -> OneSignal.GetSegmentSuccessResponse {
                try await self.contract.apps.segments.get(appId: self.appId, segmentId: self.segmentId, OneSignal.API.Apps.Segments.Request.GetQuery(includeSegmentDetail: includeSegmentDetail))
            }
            public func update(name: String, description: String? = nil, filters: [OneSignal.FilterExpression]? = nil) async throws(OneSignal.Failure) -> OneSignal.UpdateSegmentSuccessResponse {
                try await self.contract.apps.segments.update(
                    appId: self.appId,
                    segmentId: self.segmentId,
                    OneSignal.API.Apps.Segments.Request.Update(name: name, description: description, filters: filters)
                )
            }
            public func delete() async throws(OneSignal.Failure) -> OneSignal.GenericSuccessBoolResponse { try await self.contract.apps.segments.delete(appId: self.appId, segmentId: self.segmentId) }
        }

        public struct Activity: Sendable {
            let contract: OneSignal.API
            let appId: String
            let activityId: String
            public func notifications(
                name: String,
                event: OneSignal.API.Apps.LiveActivities.Request.Notifications.Event,
                eventUpdates: JSON,
                contents: OneSignal.LanguageStringMap? = nil,
                headings: OneSignal.LanguageStringMap? = nil,
                sound: String? = nil,
                iosSound: String? = nil,
                staleDate: Int64? = nil,
                dismissalDate: Int64? = nil,
                priority: Int64? = nil,
                iosRelevanceScore: Double? = nil
            ) async throws(OneSignal.Failure) -> OneSignal.UpdateLiveActivitySuccessResponse {
                try await self.contract.apps.liveActivities.notifications(
                    appId: self.appId,
                    activityId: self.activityId,
                    OneSignal.API.Apps.LiveActivities.Request.Notifications(
                        name: name,
                        event: event,
                        eventUpdates: eventUpdates,
                        contents: contents,
                        headings: headings,
                        sound: sound,
                        iosSound: iosSound,
                        staleDate: staleDate,
                        dismissalDate: dismissalDate,
                        priority: priority,
                        iosRelevanceScore: iosRelevanceScore
                    )
                )
            }
        }

        public struct Subscription: Sendable {
            let contract: OneSignal.API
            let appId: String
            let subscriptionId: String
            public var user: OneSignal.Path.App.Subscription.User { .init(contract: contract, appId: appId, subscriptionId: subscriptionId) }
            public var owner: OneSignal.Path.App.Subscription.Owner { .init(contract: contract, appId: appId, subscriptionId: subscriptionId) }
            public func update(subscription: OneSignal.Subscription? = nil) async throws(OneSignal.Failure) {
                try await self.contract.apps.subscriptions.update(appId: self.appId, subscriptionId: self.subscriptionId, OneSignal.API.Apps.Subscriptions.Request.Update(subscription: subscription))
            }
            public func delete() async throws(OneSignal.Failure) { try await self.contract.apps.subscriptions.delete(appId: self.appId, subscriptionId: self.subscriptionId) }

            public struct User: Sendable {
                let contract: OneSignal.API
                let appId: String
                let subscriptionId: String
                public var identity: OneSignal.Path.App.Subscription.User.Identity { .init(contract: contract, appId: appId, subscriptionId: subscriptionId) }

                public struct Identity: Sendable {
                    let contract: OneSignal.API
                    let appId: String
                    let subscriptionId: String
                    public func get() async throws(OneSignal.Failure) -> OneSignal.UserIdentityBody {
                        try await self.contract.apps.subscriptions.user.identity.get(appId: self.appId, subscriptionId: self.subscriptionId)
                    }
                    public func update(identity: [String: String]? = nil) async throws(OneSignal.Failure) -> OneSignal.UserIdentityBody {
                        try await self.contract.apps.subscriptions.user.identity.update(
                            appId: self.appId,
                            subscriptionId: self.subscriptionId,
                            OneSignal.API.Apps.Subscriptions.User.Identity.Request.Update(identity: identity)
                        )
                    }
                }
            }

            public struct Owner: Sendable {
                let contract: OneSignal.API
                let appId: String
                let subscriptionId: String
                public func update(identity: [String: String]? = nil) async throws(OneSignal.Failure) -> OneSignal.UserIdentityBody {
                    try await self.contract.apps.subscriptions.owner.update(
                        appId: self.appId,
                        subscriptionId: self.subscriptionId,
                        OneSignal.API.Apps.Subscriptions.Owner.Request.Update(identity: identity)
                    )
                }
            }
        }

        public struct Token: Sendable {
            let contract: OneSignal.API
            let appId: String
            let tokenType: String
            let token: String
            public func update(subscription: OneSignal.Subscription? = nil) async throws(OneSignal.Failure) -> JSON {
                try await self.contract.apps.subscriptionsByToken.update(
                    appId: self.appId,
                    tokenType: self.tokenType,
                    token: self.token,
                    OneSignal.API.Apps.SubscriptionsByToken.Request.Update(subscription: subscription)
                )
            }
        }

        public struct Notification: Sendable {
            let contract: OneSignal.API
            let appId: String
            let notificationId: String
            public func unsubscribe(token: String) async throws(OneSignal.Failure) -> OneSignal.GenericSuccessBoolResponse {
                try await self.contract.apps.notifications.unsubscribe(appId: self.appId, notificationId: self.notificationId, OneSignal.API.Apps.Notifications.Request.UnsubscribeQuery(token: token))
            }
        }

        public struct Journey: Sendable {
            let contract: OneSignal.API
            let appId: String
            let journeyId: String
            public var stats: OneSignal.Path.App.Journey.Stats { .init(contract: contract, appId: appId, journeyId: journeyId) }
            public var nodes: OneSignal.Path.App.Journey.Nodes { .init(contract: contract, appId: appId, journeyId: journeyId) }
            public func node(_ nodeId: String) -> OneSignal.Path.App.Journey.Node { .init(contract: contract, appId: appId, journeyId: journeyId, nodeId: nodeId) }
            public func get() async throws(OneSignal.Failure) -> OneSignal.Journey { try await self.contract.apps.journeys.get(appId: self.appId, journeyId: self.journeyId) }
            public func update(
                name: String? = nil,
                description: String? = nil,
                audience: OneSignal.JourneyAudience? = nil,
                earlyExit: OneSignal.JourneyEarlyExit? = nil,
                reentryRules: OneSignal.JourneyReentryRules? = nil,
                schedule: OneSignal.JourneySchedule? = nil,
                nodes: [OneSignal.JourneyNode]? = nil,
                state: OneSignal.API.Apps.Journeys.Request.Update.State? = nil,
                concurrencyKey: String? = nil
            ) async throws(OneSignal.Failure) -> OneSignal.Journey {
                try await self.contract.apps.journeys.update(
                    appId: self.appId,
                    journeyId: self.journeyId,
                    OneSignal.API.Apps.Journeys.Request.Update(
                        name: name,
                        description: description,
                        audience: audience,
                        earlyExit: earlyExit,
                        reentryRules: reentryRules,
                        schedule: schedule,
                        nodes: nodes,
                        state: state,
                        concurrencyKey: concurrencyKey
                    )
                )
            }
            public func delete() async throws(OneSignal.Failure) -> OneSignal.GenericSuccessBoolResponse { try await self.contract.apps.journeys.delete(appId: self.appId, journeyId: self.journeyId) }
            public func duplicate(overrides: OneSignal.DuplicateJourneyOverrides? = nil) async throws(OneSignal.Failure) -> OneSignal.Journey {
                try await self.contract.apps.journeys.duplicate(appId: self.appId, journeyId: self.journeyId, OneSignal.API.Apps.Journeys.Request.Duplicate(overrides: overrides))
            }

            public struct Stats: Sendable {
                let contract: OneSignal.API
                let appId: String
                let journeyId: String
                public func get() async throws(OneSignal.Failure) -> OneSignal.JourneyStats { try await self.contract.apps.journeys.stats.get(appId: self.appId, journeyId: self.journeyId) }
            }

            public struct Nodes: Sendable {
                let contract: OneSignal.API
                let appId: String
                let journeyId: String
            }

            public struct Node: Sendable {
                let contract: OneSignal.API
                let appId: String
                let journeyId: String
                let nodeId: String
                public func update(
                    clientNodeId: String? = nil,
                    annotation: String? = nil,
                    durationSeconds: Int64? = nil,
                    relativeTo: OneSignal.API.Apps.Journeys.Nodes.Request.Update.RelativeTo? = nil,
                    windows: [OneSignal.JourneyTimeWindow]? = nil,
                    timeZone: String? = nil,
                    useUserTimeZone: Bool? = nil,
                    templateId: String? = nil,
                    iamId: String? = nil,
                    userTtlSeconds: Int64? = nil,
                    webhookId: String? = nil,
                    assignments: [String: String]? = nil,
                    randomizeOnEntry: Bool? = nil,
                    branches: [OneSignal.JourneyBranch]? = nil,
                    expiration: OneSignal.JourneyWaitUntilExpiration? = nil,
                    concurrencyKey: String? = nil
                ) async throws(OneSignal.Failure) -> OneSignal.Journey {
                    try await self.contract.apps.journeys.nodes.update(
                        appId: self.appId,
                        journeyId: self.journeyId,
                        nodeId: self.nodeId,
                        OneSignal.API.Apps.Journeys.Nodes.Request.Update(
                            clientNodeId: clientNodeId,
                            annotation: annotation,
                            durationSeconds: durationSeconds,
                            relativeTo: relativeTo,
                            windows: windows,
                            timeZone: timeZone,
                            useUserTimeZone: useUserTimeZone,
                            templateId: templateId,
                            iamId: iamId,
                            userTtlSeconds: userTtlSeconds,
                            webhookId: webhookId,
                            assignments: assignments,
                            randomizeOnEntry: randomizeOnEntry,
                            branches: branches,
                            expiration: expiration,
                            concurrencyKey: concurrencyKey
                        )
                    )
                }
            }
        }

        public struct InAppMessage: Sendable {
            let contract: OneSignal.API
            let appId: String
            let inAppMessageId: String
            public var setEnabled: OneSignal.Path.App.InAppMessage.SetEnabled { .init(contract: contract, appId: appId, inAppMessageId: inAppMessageId) }
            public var stats: OneSignal.Path.App.InAppMessage.Stats { .init(contract: contract, appId: appId, inAppMessageId: inAppMessageId) }
            public func get() async throws(OneSignal.Failure) -> OneSignal.InAppMessageDetailResponse {
                try await self.contract.apps.inAppMessages.get(appId: self.appId, inAppMessageId: self.inAppMessageId)
            }
            public func replace(isDraft: Bool, inAppMessage: OneSignal.UpdateInAppMessageInput) async throws(OneSignal.Failure) -> OneSignal.InAppMessageIdResponse {
                try await self.contract.apps.inAppMessages.replace(
                    appId: self.appId,
                    inAppMessageId: self.inAppMessageId,
                    OneSignal.API.Apps.InAppMessages.Request.Replace(isDraft: isDraft, inAppMessage: inAppMessage)
                )
            }
            public func delete() async throws(OneSignal.Failure) -> OneSignal.InAppMessageDeleteResponse {
                try await self.contract.apps.inAppMessages.delete(appId: self.appId, inAppMessageId: self.inAppMessageId)
            }

            public struct SetEnabled: Sendable {
                let contract: OneSignal.API
                let appId: String
                let inAppMessageId: String
                public func replace(enabled: Bool) async throws(OneSignal.Failure) -> OneSignal.InAppMessageStatusResponse {
                    try await self.contract.apps.inAppMessages.setEnabled.replace(
                        appId: self.appId,
                        inAppMessageId: self.inAppMessageId,
                        OneSignal.API.Apps.InAppMessages.SetEnabled.Request.Replace(enabled: enabled)
                    )
                }
            }

            public struct Stats: Sendable {
                let contract: OneSignal.API
                let appId: String
                let inAppMessageId: String
                public func get(
                    groupBy: OneSignal.Joined<OneSignal.API.Apps.InAppMessages.Stats.Request.GetQuery.GroupBy>? = nil,
                    clickType: OneSignal.API.Apps.InAppMessages.Stats.Request.GetQuery.ClickType? = nil,
                    pageNames: OneSignal.Joined<String>? = nil,
                    elementNames: OneSignal.Joined<String>? = nil,
                    showDeletedPages: Bool? = nil,
                    showDeletedElements: Bool? = nil
                ) async throws(OneSignal.Failure) -> OneSignal.InAppMessageStatsResponse {
                    try await self.contract.apps.inAppMessages.stats.get(
                        appId: self.appId,
                        inAppMessageId: self.inAppMessageId,
                        OneSignal.API.Apps.InAppMessages.Stats.Request.GetQuery(
                            groupBy: groupBy,
                            clickType: clickType,
                            pageNames: pageNames,
                            elementNames: elementNames,
                            showDeletedPages: showDeletedPages,
                            showDeletedElements: showDeletedElements
                        )
                    )
                }
            }
        }
    }
}
