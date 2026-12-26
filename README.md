# onesignal-api

An unofficial interface for the OneSignal API. Not affiliated with OneSignal.

Use this package when a program sends push messages, mail or texts through OneSignal.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/onesignal-api", branch: "main")`
- `.product(name: "OneSignal", package: "onesignal-api")`
- `.product(name: "OneSignal HTTP Client", package: "onesignal-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "OneSignal Test Support", package: "onesignal-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `OneSignal` (library)
- `OneSignal HTTP Client` (library)
- `OneSignal Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### OneSignal

- `One Signal.API` (typealias)
- `One Signal.Path` (struct)
- `One Signal.Path.App` (struct)
- `One Signal.Path.App.Activities` (struct)
- `One Signal.Path.App.Activities.Activity` (struct)
- `One Signal.Path.App.Activities.ActivityType` (struct)
- `One Signal.Path.App.Activity` (struct)
- `One Signal.Path.App.Auth` (struct)
- `One Signal.Path.App.Auth.Token` (struct)
- `One Signal.Path.App.Auth.Tokens` (struct)
- `One Signal.Path.App.EmailAnalytics` (struct)
- `One Signal.Path.App.EmailAnalytics.DeliveryMetrics` (struct)
- `One Signal.Path.App.EmailAnalytics.ProviderMetrics` (struct)
- `One Signal.Path.App.EmailAnalytics.ProviderMetricsTimeseries` (struct)
- `One Signal.Path.App.InAppMessage` (struct)
- `One Signal.Path.App.InAppMessage.SetEnabled` (struct)
- `One Signal.Path.App.InAppMessage.Stats` (struct)
- `One Signal.Path.App.InAppMessages` (struct)
- `One Signal.Path.App.Journey` (struct)
- `One Signal.Path.App.Journey.Node` (struct)
- `One Signal.Path.App.Journey.Nodes` (struct)
- `One Signal.Path.App.Journey.Stats` (struct)
- `One Signal.Path.App.Journeys` (struct)
- `One Signal.Path.App.LiveActivities` (struct)
- `One Signal.Path.App.Notification` (struct)
- `One Signal.Path.App.Notifications` (struct)
- `One Signal.Path.App.Outcomes` (struct)
- `One Signal.Path.App.Segment` (struct)
- `One Signal.Path.App.Segments` (struct)
- `One Signal.Path.App.Subscription` (struct)
- `One Signal.Path.App.Subscription.Owner` (struct)
- `One Signal.Path.App.Subscription.User` (struct)
- `One Signal.Path.App.Subscription.User.Identity` (struct)
- `One Signal.Path.App.Subscriptions` (struct)
- `One Signal.Path.App.SubscriptionsByToken` (struct)
- `One Signal.Path.App.Token` (struct)
- `One Signal.Path.App.Users` (struct)
- `One Signal.Path.App.Users.Alias` (struct)
- `One Signal.Path.App.Users.Alias.AliasLabelToDelete` (struct)
- `One Signal.Path.App.Users.Alias.Identity` (struct)
- `One Signal.Path.App.Users.By` (struct)
- `One Signal.Path.Apps` (struct)
- `One Signal.Path.Journeys` (struct)
- `One Signal.Path.Journeys.Schema` (struct)
- `One Signal.Path.Notification` (struct)
- `One Signal.Path.Notifications` (struct)
- `One Signal.Path.Notifications.CountUnsaved` (struct)
- `One Signal.Path.Organization` (struct)
- `One Signal.Path.Organization.AuditLogs` (struct)
- `One Signal.Path.Organizations` (struct)
- `One Signal.Path.Players` (struct)
- `One Signal.Path.Players.CsvExport` (struct)
- `One Signal.Path.Template` (struct)
- `One Signal.Path.Templates` (struct)
- `One Signal.Token` (struct)
- `OneSignalContracts` (enum)
- `OneSignalContracts.API` (struct)
- `OneSignalContracts.API.Apps` (struct)
- `OneSignalContracts.API.Apps.Activities` (struct)
- `OneSignalContracts.API.Apps.Activities.Activity` (struct)
- `OneSignalContracts.API.Apps.Activities.Activity.Interface` (protocol)
- `OneSignalContracts.API.Apps.Activities.Activity.Request` (enum)
- `OneSignalContracts.API.Apps.Activities.Activity.Request.Update` (struct)
- `OneSignalContracts.API.Apps.Activities.Activity.Request.Update.Event` (enum)
- `OneSignalContracts.API.Apps.Activities.Interface` (protocol)
- `OneSignalContracts.API.Apps.Auth` (struct)
- `OneSignalContracts.API.Apps.Auth.Interface` (protocol)
- `OneSignalContracts.API.Apps.Auth.Tokens` (struct)
- `OneSignalContracts.API.Apps.Auth.Tokens.Interface` (protocol)
- `OneSignalContracts.API.Apps.Auth.Tokens.Request` (enum)
- `OneSignalContracts.API.Apps.Auth.Tokens.Request.Create` (struct)
- `OneSignalContracts.API.Apps.Auth.Tokens.Request.Create.IpAllowlistMode` (enum)
- `OneSignalContracts.API.Apps.Auth.Tokens.Request.Update` (struct)
- `OneSignalContracts.API.Apps.Auth.Tokens.Request.Update.IpAllowlistMode` (enum)
- `OneSignalContracts.API.Apps.EmailAnalytics` (struct)
- `OneSignalContracts.API.Apps.EmailAnalytics.DeliveryMetrics` (struct)
- `OneSignalContracts.API.Apps.EmailAnalytics.DeliveryMetrics.Interface` (protocol)
- `OneSignalContracts.API.Apps.EmailAnalytics.Interface` (protocol)
- `OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetrics` (struct)
- `OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetrics.Interface` (protocol)
- `OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetrics.Request` (enum)
- `OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetrics.Request.GetQuery` (struct)
- `OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetricsTimeseries` (struct)
- `OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Interface` (protocol)
- `OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Request` (enum)
- `OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Request.GetQuery` (struct)
- `OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Request.GetQuery.Granularity` (enum)
- `OneSignalContracts.API.Apps.InAppMessages` (struct)
- `OneSignalContracts.API.Apps.InAppMessages.Interface` (protocol)
- `OneSignalContracts.API.Apps.InAppMessages.Request` (enum)
- `OneSignalContracts.API.Apps.InAppMessages.Request.Create` (struct)
- `OneSignalContracts.API.Apps.InAppMessages.Request.GetAppIdQuery` (struct)
- `OneSignalContracts.API.Apps.InAppMessages.Request.Replace` (struct)
- `OneSignalContracts.API.Apps.InAppMessages.SetEnabled` (struct)
- `OneSignalContracts.API.Apps.InAppMessages.SetEnabled.Interface` (protocol)
- `OneSignalContracts.API.Apps.InAppMessages.SetEnabled.Request` (enum)
- `OneSignalContracts.API.Apps.InAppMessages.SetEnabled.Request.Replace` (struct)
- `OneSignalContracts.API.Apps.InAppMessages.Stats` (struct)
- `OneSignalContracts.API.Apps.InAppMessages.Stats.Interface` (protocol)
- `OneSignalContracts.API.Apps.InAppMessages.Stats.Request` (enum)
- `OneSignalContracts.API.Apps.InAppMessages.Stats.Request.GetQuery` (struct)
- `OneSignalContracts.API.Apps.InAppMessages.Stats.Request.GetQuery.ClickType` (enum)
- `OneSignalContracts.API.Apps.InAppMessages.Stats.Request.GetQuery.GroupBy` (enum)
- `OneSignalContracts.API.Apps.Interface` (protocol)
- `OneSignalContracts.API.Apps.Journeys` (struct)
- `OneSignalContracts.API.Apps.Journeys.Interface` (protocol)
- `OneSignalContracts.API.Apps.Journeys.Nodes` (struct)
- `OneSignalContracts.API.Apps.Journeys.Nodes.Interface` (protocol)
- `OneSignalContracts.API.Apps.Journeys.Nodes.Request` (enum)
- `OneSignalContracts.API.Apps.Journeys.Nodes.Request.Update` (struct)
- `OneSignalContracts.API.Apps.Journeys.Nodes.Request.Update.RelativeTo` (enum)
- `OneSignalContracts.API.Apps.Journeys.Request` (enum)
- `OneSignalContracts.API.Apps.Journeys.Request.Create` (struct)
- `OneSignalContracts.API.Apps.Journeys.Request.Duplicate` (struct)
- `OneSignalContracts.API.Apps.Journeys.Request.GetAppIdQuery` (struct)
- `OneSignalContracts.API.Apps.Journeys.Request.Update` (struct)
- `OneSignalContracts.API.Apps.Journeys.Request.Update.State` (enum)
- `OneSignalContracts.API.Apps.Journeys.Stats` (struct)
- `OneSignalContracts.API.Apps.Journeys.Stats.Interface` (protocol)
- `OneSignalContracts.API.Apps.LiveActivities` (struct)
- `OneSignalContracts.API.Apps.LiveActivities.Interface` (protocol)
- `OneSignalContracts.API.Apps.LiveActivities.Request` (enum)
- `OneSignalContracts.API.Apps.LiveActivities.Request.Notifications` (struct)
- `OneSignalContracts.API.Apps.LiveActivities.Request.Notifications.Event` (enum)
- `OneSignalContracts.API.Apps.Notifications` (struct)
- `OneSignalContracts.API.Apps.Notifications.Interface` (protocol)
- `OneSignalContracts.API.Apps.Notifications.Request` (enum)
- `OneSignalContracts.API.Apps.Notifications.Request.UnsubscribeQuery` (struct)
- `OneSignalContracts.API.Apps.Outcomes` (struct)
- `OneSignalContracts.API.Apps.Outcomes.Interface` (protocol)
- `OneSignalContracts.API.Apps.Outcomes.Request` (enum)
- `OneSignalContracts.API.Apps.Outcomes.Request.GetQuery` (struct)
- `OneSignalContracts.API.Apps.Request` (enum)
- `OneSignalContracts.API.Apps.Request.Create` (struct)
- `OneSignalContracts.API.Apps.Request.Create.ApnsEnv` (enum)
- `OneSignalContracts.API.Apps.Request.CustomEvents` (struct)
- `OneSignalContracts.API.Apps.Request.Replace` (struct)
- `OneSignalContracts.API.Apps.Request.Replace.ApnsEnv` (enum)
- `OneSignalContracts.API.Apps.Segments` (struct)
- `OneSignalContracts.API.Apps.Segments.Interface` (protocol)
- `OneSignalContracts.API.Apps.Segments.Request` (enum)
- `OneSignalContracts.API.Apps.Segments.Request.Create` (struct)
- `OneSignalContracts.API.Apps.Segments.Request.GetQuery` (struct)
- `OneSignalContracts.API.Apps.Segments.Request.ListQuery` (struct)
- `OneSignalContracts.API.Apps.Segments.Request.Update` (struct)
- `OneSignalContracts.API.Apps.Subscriptions` (struct)
- `OneSignalContracts.API.Apps.Subscriptions.Interface` (protocol)
- `OneSignalContracts.API.Apps.Subscriptions.Owner` (struct)
- `OneSignalContracts.API.Apps.Subscriptions.Owner.Interface` (protocol)
- `OneSignalContracts.API.Apps.Subscriptions.Owner.Request` (enum)
- `OneSignalContracts.API.Apps.Subscriptions.Owner.Request.Update` (struct)
- `OneSignalContracts.API.Apps.Subscriptions.Request` (enum)
- `OneSignalContracts.API.Apps.Subscriptions.Request.Update` (struct)
- `OneSignalContracts.API.Apps.Subscriptions.User` (struct)
- `OneSignalContracts.API.Apps.Subscriptions.User.Identity` (struct)
- `OneSignalContracts.API.Apps.Subscriptions.User.Identity.Interface` (protocol)
- `OneSignalContracts.API.Apps.Subscriptions.User.Identity.Request` (enum)
- `OneSignalContracts.API.Apps.Subscriptions.User.Identity.Request.Update` (struct)
- `OneSignalContracts.API.Apps.Subscriptions.User.Interface` (protocol)
- `OneSignalContracts.API.Apps.SubscriptionsByToken` (struct)
- `OneSignalContracts.API.Apps.SubscriptionsByToken.Interface` (protocol)
- `OneSignalContracts.API.Apps.SubscriptionsByToken.Request` (enum)
- `OneSignalContracts.API.Apps.SubscriptionsByToken.Request.Update` (struct)
- `OneSignalContracts.API.Apps.Users` (struct)
- `OneSignalContracts.API.Apps.Users.By` (struct)
- `OneSignalContracts.API.Apps.Users.By.Identity` (struct)
- `OneSignalContracts.API.Apps.Users.By.Identity.Interface` (protocol)
- `OneSignalContracts.API.Apps.Users.By.Identity.Request` (enum)
- `OneSignalContracts.API.Apps.Users.By.Identity.Request.Update` (struct)
- `OneSignalContracts.API.Apps.Users.By.Interface` (protocol)
- `OneSignalContracts.API.Apps.Users.By.Request` (enum)
- `OneSignalContracts.API.Apps.Users.By.Request.Subscriptions` (struct)
- `OneSignalContracts.API.Apps.Users.By.Request.Update` (struct)
- `OneSignalContracts.API.Apps.Users.Interface` (protocol)
- `OneSignalContracts.API.Apps.Users.RequestValues` (enum)
- `OneSignalContracts.API.Apps.Users.RequestValues.CallAsFunction` (struct)
- `OneSignalContracts.API.Interface` (protocol)
- `OneSignalContracts.API.Journeys` (struct)
- `OneSignalContracts.API.Journeys.Interface` (protocol)
- `OneSignalContracts.API.Journeys.Schema` (struct)
- `OneSignalContracts.API.Journeys.Schema.Interface` (protocol)
- `OneSignalContracts.API.Journeys.Schema.Request` (enum)
- `OneSignalContracts.API.Journeys.Schema.Request.GetQuery` (struct)
- `OneSignalContracts.API.Journeys.Schema.Request.GetQuery.Operation` (enum)
- `OneSignalContracts.API.Notifications` (struct)
- `OneSignalContracts.API.Notifications.CountUnsaved` (struct)
- `OneSignalContracts.API.Notifications.CountUnsaved.Interface` (protocol)
- `OneSignalContracts.API.Notifications.CountUnsaved.Request` (enum)
- `OneSignalContracts.API.Notifications.CountUnsaved.Request.Create` (struct)
- `OneSignalContracts.API.Notifications.CountUnsaved.Request.Create.TargetChannel` (enum)
- `OneSignalContracts.API.Notifications.Interface` (protocol)
- `OneSignalContracts.API.Notifications.Request` (enum)
- `OneSignalContracts.API.Notifications.Request.Create` (struct)
- `OneSignalContracts.API.Notifications.Request.Create.Aggregation` (enum)
- `OneSignalContracts.API.Notifications.Request.Create.Contents` (struct)
- `OneSignalContracts.API.Notifications.Request.Create.Headings` (struct)
- `OneSignalContracts.API.Notifications.Request.Create.HuaweiCategory` (enum)
- `OneSignalContracts.API.Notifications.Request.Create.Subtitle` (struct)
- `OneSignalContracts.API.Notifications.Request.Create.TargetChannel` (enum)
- `OneSignalContracts.API.Notifications.Request.DeleteQuery` (struct)
- `OneSignalContracts.API.Notifications.Request.ExportEventsQuery` (struct)
- `OneSignalContracts.API.Notifications.Request.GetQuery` (struct)
- `OneSignalContracts.API.Notifications.Request.History` (struct)
- `OneSignalContracts.API.Notifications.Request.History.Events` (enum)
- `OneSignalContracts.API.Notifications.Request.ListQuery` (struct)
- `OneSignalContracts.API.Organizations` (struct)
- `OneSignalContracts.API.Organizations.AuditLogs` (struct)
- `OneSignalContracts.API.Organizations.AuditLogs.Interface` (protocol)
- `OneSignalContracts.API.Organizations.AuditLogs.Request` (enum)
- `OneSignalContracts.API.Organizations.AuditLogs.Request.GetQuery` (struct)
- `OneSignalContracts.API.Organizations.Interface` (protocol)
- `OneSignalContracts.API.Players` (struct)
- `OneSignalContracts.API.Players.CsvExport` (struct)
- `OneSignalContracts.API.Players.CsvExport.Interface` (protocol)
- `OneSignalContracts.API.Players.CsvExport.Request` (enum)
- `OneSignalContracts.API.Players.CsvExport.Request.Create` (struct)
- `OneSignalContracts.API.Players.CsvExport.Request.CreateQuery` (struct)
- `OneSignalContracts.API.Players.Interface` (protocol)
- `OneSignalContracts.API.Templates` (struct)
- `OneSignalContracts.API.Templates.Interface` (protocol)
- `OneSignalContracts.API.Templates.Request` (enum)
- `OneSignalContracts.API.Templates.Request.CopyToApp` (struct)
- `OneSignalContracts.API.Templates.Request.CopyToAppQuery` (struct)
- `OneSignalContracts.API.Templates.Request.Create` (struct)
- `OneSignalContracts.API.Templates.Request.DeleteQuery` (struct)
- `OneSignalContracts.API.Templates.Request.GetQuery` (struct)
- `OneSignalContracts.API.Templates.Request.GetQuery.Channel` (enum)
- `OneSignalContracts.API.Templates.Request.GetTemplateIdQuery` (struct)
- `OneSignalContracts.API.Templates.Request.Update` (struct)
- `OneSignalContracts.API.Templates.Request.UpdateQuery` (struct)

### OneSignal_Test_Support

- `OneSignalContracts.API.Laws` (enum)

### OneSignal_Types

- `One Signal` (enum)
- `One Signal.Alternatives` (struct)
- `One Signal.Alternatives.Buffer` (typealias)
- `One Signal.Alternatives.Failure` (typealias)
- `One Signal.Alternatives.Input` (typealias)
- `One Signal.ApiKeyToken` (struct)
- `One Signal.ApiKeyToken.IpAllowlistMode` (enum)
- `One Signal.ApiKeyTokensListResponse` (struct)
- `One Signal.App` (struct)
- `One Signal.App.ApnsEnv` (enum)
- `One Signal.AuditLogActor` (struct)
- `One Signal.AuditLogContext` (struct)
- `One Signal.AuditLogEvent` (struct)
- `One Signal.AuditLogTarget` (struct)
- `One Signal.BasicNotificationAllOfAndroidBackgroundLayout` (struct)
- `One Signal.Button` (struct)
- `One Signal.CreateApiKeyResponse` (struct)
- `One Signal.CreateInAppMessageInput` (struct)
- `One Signal.CreateNotificationSuccessResponse` (struct)
- `One Signal.CreateSegmentSuccessResponse` (struct)
- `One Signal.CustomEvent` (struct)
- `One Signal.DeliveryData` (struct)
- `One Signal.DuplicateJourneyOverrides` (struct)
- `One Signal.EmailMetrics` (struct)
- `One Signal.EmailProviderMetrics` (struct)
- `One Signal.EmailProviderMetricsEvent` (struct)
- `One Signal.EmailProviderMetricsResponse` (struct)
- `One Signal.EmailProviderMetricsTimeseriesResponse` (struct)
- `One Signal.EmailReputationResponse` (struct)
- `One Signal.EmailReputationWindow` (struct)
- `One Signal.EmailWarmUp` (struct)
- `One Signal.EmailWarmUp.Status` (enum)
- `One Signal.EmailWarmUp.Strategy` (enum)
- `One Signal.EmailWarmUpRequest` (struct)
- `One Signal.EmailWarmUpRequest.Strategy` (enum)
- `One Signal.EmailWarmUpStage` (struct)
- `One Signal.EstimateNotificationRecipientsSuccessResponse` (struct)
- `One Signal.ExportEventsSuccessResponse` (struct)
- `One Signal.ExportSubscriptionsSuccessResponse` (struct)
- `One Signal.Failure` (enum)
- `One Signal.Failure.Explanation` (struct)
- `One Signal.Failure.Refusal` (struct)
- `One Signal.Failure.Refusal.Body` (typealias)
- `One Signal.Failure.Refusal.Buffer` (typealias)
- `One Signal.Failure.Refusal.Failure` (typealias)
- `One Signal.Failure.Refusal.Input` (typealias)
- `One Signal.Failure.Refusal.Output` (typealias)
- `One Signal.Filter` (struct)
- `One Signal.FilterExpression` (enum)
- `One Signal.GenericSuccessBoolResponse` (struct)
- `One Signal.GetSegmentSuccessResponse` (struct)
- `One Signal.GetSegmentsSuccessResponse` (struct)
- `One Signal.InAppMessageDeleteResponse` (struct)
- `One Signal.InAppMessageDetail` (struct)
- `One Signal.InAppMessageDetail.CreatedSource` (enum)
- `One Signal.InAppMessageDetail.Status` (enum)
- `One Signal.InAppMessageDetailResponse` (struct)
- `One Signal.InAppMessageIdPayload` (struct)
- `One Signal.InAppMessageIdResponse` (struct)
- `One Signal.InAppMessageListItem` (struct)
- `One Signal.InAppMessageListItem.CreatedSource` (enum)
- `One Signal.InAppMessageListItem.Status` (enum)
- `One Signal.InAppMessageListPayload` (struct)
- `One Signal.InAppMessageListResponse` (struct)
- `One Signal.InAppMessageStatsPayload` (struct)
- `One Signal.InAppMessageStatsResponse` (struct)
- `One Signal.InAppMessageStatsRow` (struct)
- `One Signal.InAppMessageStatusPayload` (struct)
- `One Signal.InAppMessageStatusPayload.Status` (enum)
- `One Signal.InAppMessageStatusResponse` (struct)
- `One Signal.InAppMessageTriggerCondition` (struct)
- `One Signal.InAppMessageTriggerCondition.Kind` (enum)
- `One Signal.InAppMessageTriggerCondition.Operator` (enum)
- `One Signal.InAppMessageTriggerSet` (struct)
- `One Signal.Joined` (struct)
- `One Signal.Joined.Fields` (struct)
- `One Signal.Joined.Fields.Buffer` (typealias)
- `One Signal.Joined.Fields.Failure` (typealias)
- `One Signal.Joined.Fields.Input` (typealias)
- `One Signal.Joined.Fields.Output` (typealias)
- `One Signal.Journey` (struct)
- `One Signal.Journey.State` (enum)
- `One Signal.JourneyAudience` (struct)
- `One Signal.JourneyAudience.Kind` (enum)
- `One Signal.JourneyBranch` (struct)
- `One Signal.JourneyBranchStats` (struct)
- `One Signal.JourneyCondition` (struct)
- `One Signal.JourneyCondition.Action` (enum)
- `One Signal.JourneyCondition.Kind` (enum)
- `One Signal.JourneyEarlyExit` (struct)
- `One Signal.JourneyEarlyExitRules` (struct)
- `One Signal.JourneyEarlyExitRulesOnEvent` (struct)
- `One Signal.JourneyEarlyExitRulesOnSegment` (struct)
- `One Signal.JourneyEventAttribute` (struct)
- `One Signal.JourneyEventAttribute.Operator` (enum)
- `One Signal.JourneyListAudience` (struct)
- `One Signal.JourneyListAudience.Kind` (enum)
- `One Signal.JourneyListItem` (struct)
- `One Signal.JourneyListItem.State` (enum)
- `One Signal.JourneyListResponse` (struct)
- `One Signal.JourneyMessageStats` (struct)
- `One Signal.JourneyNode` (struct)
- `One Signal.JourneyNode.Kind` (enum)
- `One Signal.JourneyNode.RelativeTo` (enum)
- `One Signal.JourneyNodeStats` (struct)
- `One Signal.JourneyNodeStats.Kind` (enum)
- `One Signal.JourneyReentryRules` (struct)
- `One Signal.JourneySchedule` (struct)
- `One Signal.JourneySchemaResponse` (struct)
- `One Signal.JourneySchemaResponse.Document` (enum)
- `One Signal.JourneySchemaResponse.Operation` (enum)
- `One Signal.JourneyStats` (struct)
- `One Signal.JourneyTimeWindow` (struct)
- `One Signal.JourneyTimeWindow.End` (struct)
- `One Signal.JourneyTimeWindow.Start` (struct)
- `One Signal.JourneyWaitUntilExpiration` (struct)
- `One Signal.LanguageStringMap` (struct)
- `One Signal.ListAuditLogsSuccessResponse` (struct)
- `One Signal.NotificationHistorySuccessResponse` (struct)
- `One Signal.NotificationSlice` (struct)
- `One Signal.NotificationWithMeta` (struct)
- `One Signal.NotificationWithMeta.Aggregation` (enum)
- `One Signal.NotificationWithMeta.Contents` (struct)
- `One Signal.NotificationWithMeta.Headings` (struct)
- `One Signal.NotificationWithMeta.HuaweiCategory` (enum)
- `One Signal.NotificationWithMeta.Subtitle` (struct)
- `One Signal.NotificationWithMeta.TargetChannel` (enum)
- `One Signal.Operator` (struct)
- `One Signal.Operator.OperatorValue` (enum)
- `One Signal.OutcomeData` (struct)
- `One Signal.OutcomeData.Aggregation` (enum)
- `One Signal.OutcomesData` (struct)
- `One Signal.PlatformDeliveryData` (struct)
- `One Signal.PlatformDeliveryData.Email` (struct)
- `One Signal.PlatformDeliveryData.Sms` (struct)
- `One Signal.PropertiesBody` (struct)
- `One Signal.PropertiesDeltas` (struct)
- `One Signal.PropertiesObject` (struct)
- `One Signal.Purchase` (struct)
- `One Signal.SegmentData` (struct)
- `One Signal.SegmentDetails` (struct)
- `One Signal.SegmentDetails.Source` (enum)
- `One Signal.StartLiveActivitySuccessResponse` (struct)
- `One Signal.Subscription` (struct)
- `One Signal.Subscription.TypeValue` (enum)
- `One Signal.SubscriptionBody` (struct)
- `One Signal.TemplateResource` (struct)
- `One Signal.TemplateResource.Channel` (enum)
- `One Signal.TemplatesListResponse` (struct)
- `One Signal.UpdateInAppMessageInput` (struct)
- `One Signal.UpdateLiveActivitySuccessResponse` (struct)
- `One Signal.UpdateSegmentSuccessResponse` (struct)
- `One Signal.User` (struct)
- `One Signal.UserIdentityBody` (struct)
- `One Signal.WebButton` (struct)
- `OneSignal` (typealias)

## Operations

### `OneSignalContracts.API.Apps`

- `list()`: `GET /apps`
- `create(_:)`: `POST /apps`
- `get(appId:)`: `GET /apps/{appId}`
- `replace(appId:_:)`: `PUT /apps/{appId}`
- `customEvents(appId:_:)`: `POST /apps/{appId}/custom_events`

### `OneSignalContracts.API.Apps.Activities.Activity`

- `update(appId:activityType:_:)`: `POST /apps/{appId}/activities/activity/{activityType}`

### `OneSignalContracts.API.Apps.Auth.Tokens`

- `get(appId:)`: `GET /apps/{appId}/auth/tokens`
- `create(appId:_:)`: `POST /apps/{appId}/auth/tokens`
- `update(appId:tokenId:_:)`: `PATCH /apps/{appId}/auth/tokens/{tokenId}`
- `delete(appId:tokenId:)`: `DELETE /apps/{appId}/auth/tokens/{tokenId}`
- `rotate(appId:tokenId:)`: `POST /apps/{appId}/auth/tokens/{tokenId}/rotate`

### `OneSignalContracts.API.Apps.EmailAnalytics.DeliveryMetrics`

- `get(appId:)`: `GET /apps/{appId}/email_analytics/delivery_metrics`

### `OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetrics`

- `get(appId:_:)`: `GET /apps/{appId}/email_analytics/provider_metrics`

### `OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetricsTimeseries`

- `get(appId:_:)`: `GET /apps/{appId}/email_analytics/provider_metrics_timeseries`

### `OneSignalContracts.API.Apps.InAppMessages`

- `get(appId:_:)`: `GET /apps/{appId}/in_app_messages`
- `create(appId:_:)`: `POST /apps/{appId}/in_app_messages`
- `get(appId:inAppMessageId:)`: `GET /apps/{appId}/in_app_messages/{inAppMessageId}`
- `replace(appId:inAppMessageId:_:)`: `PUT /apps/{appId}/in_app_messages/{inAppMessageId}`
- `delete(appId:inAppMessageId:)`: `DELETE /apps/{appId}/in_app_messages/{inAppMessageId}`

### `OneSignalContracts.API.Apps.InAppMessages.SetEnabled`

- `replace(appId:inAppMessageId:_:)`: `PUT /apps/{appId}/in_app_messages/{inAppMessageId}/set_enabled`

### `OneSignalContracts.API.Apps.InAppMessages.Stats`

- `get(appId:inAppMessageId:_:)`: `GET /apps/{appId}/in_app_messages/{inAppMessageId}/stats`

### `OneSignalContracts.API.Apps.Journeys`

- `get(appId:_:)`: `GET /apps/{appId}/journeys`
- `create(appId:_:)`: `POST /apps/{appId}/journeys`
- `get(appId:journeyId:)`: `GET /apps/{appId}/journeys/{journeyId}`
- `update(appId:journeyId:_:)`: `PATCH /apps/{appId}/journeys/{journeyId}`
- `delete(appId:journeyId:)`: `DELETE /apps/{appId}/journeys/{journeyId}`
- `duplicate(appId:journeyId:_:)`: `POST /apps/{appId}/journeys/{journeyId}/duplicate`

### `OneSignalContracts.API.Apps.Journeys.Nodes`

- `update(appId:journeyId:nodeId:_:)`: `PATCH /apps/{appId}/journeys/{journeyId}/nodes/{nodeId}`

### `OneSignalContracts.API.Apps.Journeys.Stats`

- `get(appId:journeyId:)`: `GET /apps/{appId}/journeys/{journeyId}/stats`

### `OneSignalContracts.API.Apps.LiveActivities`

- `notifications(appId:activityId:_:)`: `POST /apps/{appId}/live_activities/{activityId}/notifications`

### `OneSignalContracts.API.Apps.Notifications`

- `unsubscribe(appId:notificationId:_:)`: `POST /apps/{appId}/notifications/{notificationId}/unsubscribe`

### `OneSignalContracts.API.Apps.Outcomes`

- `get(appId:_:)`: `GET /apps/{appId}/outcomes`

### `OneSignalContracts.API.Apps.Segments`

- `list(appId:_:)`: `GET /apps/{appId}/segments`
- `create(appId:_:)`: `POST /apps/{appId}/segments`
- `get(appId:segmentId:_:)`: `GET /apps/{appId}/segments/{segmentId}`
- `update(appId:segmentId:_:)`: `PATCH /apps/{appId}/segments/{segmentId}`
- `delete(appId:segmentId:)`: `DELETE /apps/{appId}/segments/{segmentId}`

### `OneSignalContracts.API.Apps.Subscriptions`

- `update(appId:subscriptionId:_:)`: `PATCH /apps/{appId}/subscriptions/{subscriptionId}`
- `delete(appId:subscriptionId:)`: `DELETE /apps/{appId}/subscriptions/{subscriptionId}`

### `OneSignalContracts.API.Apps.Subscriptions.Owner`

- `update(appId:subscriptionId:_:)`: `PATCH /apps/{appId}/subscriptions/{subscriptionId}/owner`

### `OneSignalContracts.API.Apps.Subscriptions.User.Identity`

- `get(appId:subscriptionId:)`: `GET /apps/{appId}/subscriptions/{subscriptionId}/user/identity`
- `update(appId:subscriptionId:_:)`: `PATCH /apps/{appId}/subscriptions/{subscriptionId}/user/identity`

### `OneSignalContracts.API.Apps.SubscriptionsByToken`

- `update(appId:tokenType:token:_:)`: `PATCH /apps/{appId}/subscriptions_by_token/{tokenType}/{token}`

### `OneSignalContracts.API.Apps.Users`

- `callAsFunction(appId:_:)`: `POST /apps/{appId}/users`

### `OneSignalContracts.API.Apps.Users.By`

- `get(appId:aliasLabel:aliasId:)`: `GET /apps/{appId}/users/by/{aliasLabel}/{aliasId}`
- `update(appId:aliasLabel:aliasId:_:)`: `PATCH /apps/{appId}/users/by/{aliasLabel}/{aliasId}`
- `delete(appId:aliasLabel:aliasId:)`: `DELETE /apps/{appId}/users/by/{aliasLabel}/{aliasId}`
- `subscriptions(appId:aliasLabel:aliasId:_:)`: `POST /apps/{appId}/users/by/{aliasLabel}/{aliasId}/subscriptions`

### `OneSignalContracts.API.Apps.Users.By.Identity`

- `get(appId:aliasLabel:aliasId:)`: `GET /apps/{appId}/users/by/{aliasLabel}/{aliasId}/identity`
- `update(appId:aliasLabel:aliasId:_:)`: `PATCH /apps/{appId}/users/by/{aliasLabel}/{aliasId}/identity`
- `delete(appId:aliasLabel:aliasId:aliasLabelToDelete:)`: `DELETE /apps/{appId}/users/by/{aliasLabel}/{aliasId}/identity/{aliasLabelToDelete}`

### `OneSignalContracts.API.Journeys.Schema`

- `get(_:)`: `GET /journeys/schema`

### `OneSignalContracts.API.Notifications`

- `list(_:)`: `GET /notifications`
- `create(_:)`: `POST /notifications`
- `get(notificationId:_:)`: `GET /notifications/{notificationId}`
- `delete(notificationId:_:)`: `DELETE /notifications/{notificationId}`
- `history(notificationId:_:)`: `POST /notifications/{notificationId}/history`
- `exportEvents(notificationId:_:)`: `POST /notifications/{notificationId}/export_events`

### `OneSignalContracts.API.Notifications.CountUnsaved`

- `create(_:)`: `POST /notifications/count-unsaved`

### `OneSignalContracts.API.Organizations.AuditLogs`

- `get(organizationId:_:)`: `GET /organizations/{organizationId}/audit_logs`

### `OneSignalContracts.API.Players.CsvExport`

- `create(_:_:)`: `POST /players/csv_export`

### `OneSignalContracts.API.Templates`

- `get(_:)`: `GET /templates`
- `create(_:)`: `POST /templates`
- `get(templateId:_:)`: `GET /templates/{templateId}`
- `update(templateId:_:_:)`: `PATCH /templates/{templateId}`
- `delete(templateId:_:)`: `DELETE /templates/{templateId}`
- `copyToApp(templateId:_:_:)`: `POST /templates/{templateId}/copy_to_app`

## Laws

- `OneSignal.API.Laws.answers(_:as:)`
- `OneSignal.API.Laws.reads(_:)`

## Notice

This package is independent of OneSignal: it is not made, endorsed or supported by OneSignal.

`Tests/Fixtures/openapi.yaml` is OneSignal's description, version 5.21.0, from [onesignal-go-api at 4ba6d1e](https://github.com/OneSignal/onesignal-go-api/blob/4ba6d1e6d57a03bd0b51b04844f0c90c265e3c60/api/openapi.yaml), under the MIT licence in `Tests/Fixtures/openapi.license.txt`. The generated sources are written from it, with the corrections in `Tests/Fixtures/profile.json`. Our AGPL and commercial licence cover only what we add.
