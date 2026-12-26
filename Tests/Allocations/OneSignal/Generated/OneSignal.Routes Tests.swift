#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import OneSignal
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("OneSignalContracts.API.Notifications.CountUnsaved.Create.route", expected: 2) { Benchmark.consume(OneSignalContracts.API.Notifications.CountUnsaved.Create.route) }
            Self.record("OneSignalContracts.API.Notifications.List.route", expected: 2) { Benchmark.consume(OneSignalContracts.API.Notifications.List.route) }
            Self.record("OneSignalContracts.API.Notifications.Create.route", expected: 2) { Benchmark.consume(OneSignalContracts.API.Notifications.Create.route) }
            Self.record("OneSignalContracts.API.Notifications.Get.route", expected: 2) { Benchmark.consume(OneSignalContracts.API.Notifications.Get.route) }
            Self.record("OneSignalContracts.API.Notifications.Delete.route", expected: 2) { Benchmark.consume(OneSignalContracts.API.Notifications.Delete.route) }
            Self.record("OneSignalContracts.API.Notifications.History.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Notifications.History.route) }
            Self.record("OneSignalContracts.API.Notifications.ExportEvents.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Notifications.ExportEvents.route) }
            Self.record("OneSignalContracts.API.Apps.Segments.List.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.Segments.List.route) }
            Self.record("OneSignalContracts.API.Apps.Segments.Create.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.Segments.Create.route) }
            Self.record("OneSignalContracts.API.Apps.Segments.Get.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.Segments.Get.route) }
            Self.record("OneSignalContracts.API.Apps.Segments.Update.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.Segments.Update.route) }
            Self.record("OneSignalContracts.API.Apps.Segments.Delete.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.Segments.Delete.route) }
            Self.record("OneSignalContracts.API.Apps.Outcomes.Get.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.Outcomes.Get.route) }
            Self.record("OneSignalContracts.API.Apps.EmailAnalytics.DeliveryMetrics.Get.route", expected: 4) {
                Benchmark.consume(OneSignalContracts.API.Apps.EmailAnalytics.DeliveryMetrics.Get.route)
            }
            Self.record("OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetrics.Get.route", expected: 4) {
                Benchmark.consume(OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetrics.Get.route)
            }
            Self.record("OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Get.route", expected: 4) {
                Benchmark.consume(OneSignalContracts.API.Apps.EmailAnalytics.ProviderMetricsTimeseries.Get.route)
            }
            Self.record("OneSignalContracts.API.Apps.Activities.Activity.Update.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.Activities.Activity.Update.route) }
            Self.record("OneSignalContracts.API.Apps.LiveActivities.Notifications.route", expected: 4) { Benchmark.consume(OneSignalContracts.API.Apps.LiveActivities.Notifications.route) }
            Self.record("OneSignalContracts.API.Apps.Users.By.Identity.Get.route", expected: 4) { Benchmark.consume(OneSignalContracts.API.Apps.Users.By.Identity.Get.route) }
            Self.record("OneSignalContracts.API.Apps.Users.By.Identity.Update.route", expected: 4) { Benchmark.consume(OneSignalContracts.API.Apps.Users.By.Identity.Update.route) }
            Self.record("OneSignalContracts.API.Apps.Users.By.Identity.Delete.route", expected: 4) { Benchmark.consume(OneSignalContracts.API.Apps.Users.By.Identity.Delete.route) }
            Self.record("OneSignalContracts.API.Apps.Users.By.Get.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.Users.By.Get.route) }
            Self.record("OneSignalContracts.API.Apps.Users.By.Update.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.Users.By.Update.route) }
            Self.record("OneSignalContracts.API.Apps.Users.By.Delete.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.Users.By.Delete.route) }
            Self.record("OneSignalContracts.API.Apps.Users.By.Subscriptions.route", expected: 4) { Benchmark.consume(OneSignalContracts.API.Apps.Users.By.Subscriptions.route) }
            Self.record("OneSignalContracts.API.Apps.Users.Run.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.Users.Run.route) }
            Self.record("OneSignalContracts.API.Apps.Subscriptions.User.Identity.Get.route", expected: 4) { Benchmark.consume(OneSignalContracts.API.Apps.Subscriptions.User.Identity.Get.route) }
            Self.record("OneSignalContracts.API.Apps.Subscriptions.User.Identity.Update.route", expected: 4) {
                Benchmark.consume(OneSignalContracts.API.Apps.Subscriptions.User.Identity.Update.route)
            }
            Self.record("OneSignalContracts.API.Apps.Subscriptions.Owner.Update.route", expected: 4) { Benchmark.consume(OneSignalContracts.API.Apps.Subscriptions.Owner.Update.route) }
            Self.record("OneSignalContracts.API.Apps.Subscriptions.Update.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.Subscriptions.Update.route) }
            Self.record("OneSignalContracts.API.Apps.Subscriptions.Delete.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.Subscriptions.Delete.route) }
            Self.record("OneSignalContracts.API.Apps.SubscriptionsByToken.Update.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.SubscriptionsByToken.Update.route) }
            Self.record("OneSignalContracts.API.Apps.Notifications.Unsubscribe.route", expected: 4) { Benchmark.consume(OneSignalContracts.API.Apps.Notifications.Unsubscribe.route) }
            Self.record("OneSignalContracts.API.Apps.Auth.Tokens.Get.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.Auth.Tokens.Get.route) }
            Self.record("OneSignalContracts.API.Apps.Auth.Tokens.Create.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.Auth.Tokens.Create.route) }
            Self.record("OneSignalContracts.API.Apps.Auth.Tokens.Update.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.Auth.Tokens.Update.route) }
            Self.record("OneSignalContracts.API.Apps.Auth.Tokens.Delete.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.Auth.Tokens.Delete.route) }
            Self.record("OneSignalContracts.API.Apps.Auth.Tokens.Rotate.route", expected: 4) { Benchmark.consume(OneSignalContracts.API.Apps.Auth.Tokens.Rotate.route) }
            Self.record("OneSignalContracts.API.Apps.Journeys.Stats.Get.route", expected: 4) { Benchmark.consume(OneSignalContracts.API.Apps.Journeys.Stats.Get.route) }
            Self.record("OneSignalContracts.API.Apps.Journeys.Nodes.Update.route", expected: 4) { Benchmark.consume(OneSignalContracts.API.Apps.Journeys.Nodes.Update.route) }
            Self.record("OneSignalContracts.API.Apps.Journeys.GetAppIdQuery.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.Journeys.GetAppIdQuery.route) }
            Self.record("OneSignalContracts.API.Apps.Journeys.Create.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.Journeys.Create.route) }
            Self.record("OneSignalContracts.API.Apps.Journeys.GetAppIdJourneyId.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.Journeys.GetAppIdJourneyId.route) }
            Self.record("OneSignalContracts.API.Apps.Journeys.Update.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.Journeys.Update.route) }
            Self.record("OneSignalContracts.API.Apps.Journeys.Delete.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.Journeys.Delete.route) }
            Self.record("OneSignalContracts.API.Apps.Journeys.Duplicate.route", expected: 4) { Benchmark.consume(OneSignalContracts.API.Apps.Journeys.Duplicate.route) }
            Self.record("OneSignalContracts.API.Apps.InAppMessages.SetEnabled.Replace.route", expected: 4) { Benchmark.consume(OneSignalContracts.API.Apps.InAppMessages.SetEnabled.Replace.route) }
            Self.record("OneSignalContracts.API.Apps.InAppMessages.Stats.Get.route", expected: 4) { Benchmark.consume(OneSignalContracts.API.Apps.InAppMessages.Stats.Get.route) }
            Self.record("OneSignalContracts.API.Apps.InAppMessages.GetAppIdQuery.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.InAppMessages.GetAppIdQuery.route) }
            Self.record("OneSignalContracts.API.Apps.InAppMessages.Create.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.InAppMessages.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("OneSignalContracts.API.Apps.InAppMessages.GetAppIdInAppMessageId.route", expected: 3) {
                Benchmark.consume(OneSignalContracts.API.Apps.InAppMessages.GetAppIdInAppMessageId.route)
            }
            Self.record("OneSignalContracts.API.Apps.InAppMessages.Replace.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.InAppMessages.Replace.route) }
            Self.record("OneSignalContracts.API.Apps.InAppMessages.Delete.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.InAppMessages.Delete.route) }
            Self.record("OneSignalContracts.API.Apps.List.route", expected: 2) { Benchmark.consume(OneSignalContracts.API.Apps.List.route) }
            Self.record("OneSignalContracts.API.Apps.Create.route", expected: 2) { Benchmark.consume(OneSignalContracts.API.Apps.Create.route) }
            Self.record("OneSignalContracts.API.Apps.Get.route", expected: 2) { Benchmark.consume(OneSignalContracts.API.Apps.Get.route) }
            Self.record("OneSignalContracts.API.Apps.Replace.route", expected: 2) { Benchmark.consume(OneSignalContracts.API.Apps.Replace.route) }
            Self.record("OneSignalContracts.API.Apps.CustomEvents.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Apps.CustomEvents.route) }
            Self.record("OneSignalContracts.API.Templates.GetQuery.route", expected: 2) { Benchmark.consume(OneSignalContracts.API.Templates.GetQuery.route) }
            Self.record("OneSignalContracts.API.Templates.Create.route", expected: 2) { Benchmark.consume(OneSignalContracts.API.Templates.Create.route) }
            Self.record("OneSignalContracts.API.Templates.GetTemplateId.route", expected: 2) { Benchmark.consume(OneSignalContracts.API.Templates.GetTemplateId.route) }
            Self.record("OneSignalContracts.API.Templates.Update.route", expected: 2) { Benchmark.consume(OneSignalContracts.API.Templates.Update.route) }
            Self.record("OneSignalContracts.API.Templates.Delete.route", expected: 2) { Benchmark.consume(OneSignalContracts.API.Templates.Delete.route) }
            Self.record("OneSignalContracts.API.Templates.CopyToApp.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Templates.CopyToApp.route) }
            Self.record("OneSignalContracts.API.Journeys.Schema.Get.route", expected: 2) { Benchmark.consume(OneSignalContracts.API.Journeys.Schema.Get.route) }
            Self.record("OneSignalContracts.API.Organizations.AuditLogs.Get.route", expected: 3) { Benchmark.consume(OneSignalContracts.API.Organizations.AuditLogs.Get.route) }
            Self.record("OneSignalContracts.API.Players.CsvExport.Create.route", expected: 2) { Benchmark.consume(OneSignalContracts.API.Players.CsvExport.Create.route) }
        }
    }
#endif
