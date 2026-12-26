import Byte
import JSON
import OneSignal
import Testing

@Suite
struct `OneSignal.API Tests` {}

private func written<Value: JSON.Coded>(_ type: Value.Type, _ text: Swift.String) throws(JSON.Error) -> (read: JSON, written: JSON) {
    let bytes = text.utf8.map(Byte.init(bitPattern:))
    let read = try JSON.coder.parse(bytes.span)
    return (read, try Value.coder.json(try Value.coder.parse(json: read)))
}

private func equivalent(_ first: JSON, _ second: JSON) -> Swift.Bool {
    if let first = first.object, let second = second.object {
        let members = Dictionary(second.map { ($0.key, $0.value) }) { _, last in last }
        return first.map(\.key).count == members.count
            && first.allSatisfy { member in members[member.key].map { equivalent(member.value, $0) } ?? false }
    }
    if let first = first.array, let second = second.array {
        return first.count == second.count && zip(first, second).allSatisfy { equivalent($0, $1) }
    }
    return first == second
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of App is read and written whole`() throws {
        let example = try written(
            OneSignal.App.self,
            ##"{"apns_key_id":"apns_key_id","apns_team_id":"apns_team_id","apns_p12":"apns_p12","safari_site_origin":"safari_site_origin","apns_p12_password":"apns_p12_password","created_at":"2000-01-23T04:56:07.000+00:00","safari_icon_64_64":"safari_icon_64_64","chrome_web_sub_domain":"chrome_web_sub_domain","gcm_key":"gcm_key","apns_bundle_id":"apns_bundle_id","chrome_key":"chrome_key","safari_push_id":"safari_push_id","updated_at":"2000-01-23T04:56:07.000+00:00","apns_certificates":"apns_certificates","safari_apns_p12":"safari_apns_p12","safari_icon_128_128":"safari_icon_128_128","id":"id","android_gcm_sender_id":"android_gcm_sender_id","safari_icon_32_32":"safari_icon_32_32","additional_data_is_root_payload":true,"apns_env":"sandbox","players":0,"messageable_players":6,"apns_p8":"apns_p8","chrome_web_origin":"chrome_web_origin","basic_auth_key":"basic_auth_key","site_name":"site_name","safari_icon_16_16":"safari_icon_16_16","chrome_web_default_notification_icon":"chrome_web_default_notification_icon","organization_id":"organization_id","name":"name","safari_apns_certificates":"safari_apns_certificates","safari_apns_p12_password":"safari_apns_p12_password","safari_icon_256_256":"safari_icon_256_256"}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of LanguageStringMap is read and written whole`() throws {
        let example = try written(
            OneSignal.LanguageStringMap.self,
            ##"{"de":"de","hi":"hi","fi":"fi","ru":"ru","pt":"pt","bg":"bg","lt":"lt","hr":"hr","lv":"lv","fr":"fr","hu":"hu","bs":"bs","zh-Hans":"zh-Hans","zh-Hant":"zh-Hant","ka":"ka","uk":"uk","sk":"sk","id":"id","ca":"ca","sr":"sr","sv":"sv","ko":"ko","ms":"ms","el":"el","en":"en","it":"it","zh":"zh","es":"es","et":"et","cs":"cs","ar":"ar","pa":"pa","vi":"vi","nb":"nb","th":"th","ja":"ja","fa":"fa","pl":"pl","da":"da","he":"he","ro":"ro","nl":"nl","tr":"tr"}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of NotificationSlice without its placeholders is read and written whole`() throws {
        let example = try written(OneSignal.NotificationSlice.self, ##"{"offset":6,"time_offset":"time_offset","total_count":0,"limit":1,"next_time_offset":"next_time_offset","notifications":[]}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of Purchase is read and written whole`() throws {
        let example = try written(OneSignal.Purchase.self, ##"{"amount":"0.99","iso":"USD","count":2,"sku":"com.example.coins100"}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of OutcomeData is read and written whole`() throws {
        let example = try written(OneSignal.OutcomeData.self, ##"{"aggregation":"sum","id":"id","value":0}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of OutcomesData is read and written whole`() throws {
        let example = try written(OneSignal.OutcomesData.self, ##"{"outcomes":[{"aggregation":"sum","id":"id","value":0},{"aggregation":"sum","id":"id","value":0}]}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of Segment without its placeholders is read and written whole`() throws {
        let example = try written(OneSignal.API.Apps.Segments.Request.Create.self, ##"{"name":"Inactive 30 days","id":"d5d4d1a8-1c9e-42fb-b3f2-56d3a5a9a8b7","filters":[]}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of SegmentData is read and written whole`() throws {
        let example = try written(OneSignal.SegmentData.self, ##"{"is_active":true,"updated_at":"updated_at","read_only":true,"name":"name","created_at":"created_at","id":"id","app_id":"app_id"}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of GetSegmentsSuccessResponse is read and written whole`() throws {
        let example = try written(
            OneSignal.GetSegmentsSuccessResponse.self,
            ##"{"offset":6,"total_count":0,"limit":1,"segments":[{"is_active":true,"updated_at":"updated_at","read_only":true,"name":"name","created_at":"created_at","id":"id","app_id":"app_id"},{"is_active":true,"updated_at":"updated_at","read_only":true,"name":"name","created_at":"created_at","id":"id","app_id":"app_id"}]}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of SegmentDetails without its placeholders is read and written whole`() throws {
        let example = try written(OneSignal.SegmentDetails.self, ##"{"name":"name","description":"description","created_at":6,"id":"id","source":"default","filters":[]}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of GetSegmentSuccessResponse without its placeholders is read and written whole`() throws {
        let example = try written(
            OneSignal.GetSegmentSuccessResponse.self,
            ##"{"payload":{"name":"name","description":"description","created_at":6,"id":"id","source":"default","filters":[]},"subscriber_count":0}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of UpdateSegmentRequest without its placeholders is read and written whole`() throws {
        let example = try written(OneSignal.API.Apps.Segments.Request.Update.self, ##"{"name":"name","description":"description","filters":[]}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of UpdateSegmentSuccessResponse is read and written whole`() throws {
        let example = try written(OneSignal.UpdateSegmentSuccessResponse.self, ##"{"success":true,"id":"id"}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of UpdateLiveActivityRequest is read and written whole`() throws {
        let example = try written(
            OneSignal.API.Apps.LiveActivities.Request.Notifications.self,
            ##"{"event_updates":"{}","stale_date":0,"contents":{"de":"de","hi":"hi","fi":"fi","ru":"ru","pt":"pt","bg":"bg","lt":"lt","hr":"hr","lv":"lv","fr":"fr","hu":"hu","bs":"bs","zh-Hans":"zh-Hans","zh-Hant":"zh-Hant","ka":"ka","uk":"uk","sk":"sk","id":"id","ca":"ca","sr":"sr","sv":"sv","ko":"ko","ms":"ms","el":"el","en":"en","it":"it","zh":"zh","es":"es","et":"et","cs":"cs","ar":"ar","pa":"pa","vi":"vi","nb":"nb","th":"th","ja":"ja","fa":"fa","pl":"pl","da":"da","he":"he","ro":"ro","nl":"nl","tr":"tr"},"sound":"sound","name":"name","ios_sound":"ios_sound","headings":{"de":"de","hi":"hi","fi":"fi","ru":"ru","pt":"pt","bg":"bg","lt":"lt","hr":"hr","lv":"lv","fr":"fr","hu":"hu","bs":"bs","zh-Hans":"zh-Hans","zh-Hant":"zh-Hant","ka":"ka","uk":"uk","sk":"sk","id":"id","ca":"ca","sr":"sr","sv":"sv","ko":"ko","ms":"ms","el":"el","en":"en","it":"it","zh":"zh","es":"es","et":"et","cs":"cs","ar":"ar","pa":"pa","vi":"vi","nb":"nb","th":"th","ja":"ja","fa":"fa","pl":"pl","da":"da","he":"he","ro":"ro","nl":"nl","tr":"tr"},"dismissal_date":6,"event":"update","priority":1,"ios_relevance_score":5.962133916683182}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of PropertiesObject is read and written whole`() throws {
        let example = try written(
            OneSignal.PropertiesObject.self,
            ##"{"country":"US","purchases":[{"amount":"0.99","iso":"USD","count":2,"sku":"com.example.coins100"},{"amount":"0.99","iso":"USD","count":2,"sku":"com.example.coins100"}],"ip":"203.0.113.10","timezone_id":"America/Los_Angeles","language":"en","first_active":1,"last_active":5,"lat":0.8008281904610115,"long":6.027456183070403,"tags":{"level":"10","vip":"true"},"amount_spent":5.637376656633329}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of PropertiesDeltas is read and written whole`() throws {
        let example = try written(
            OneSignal.PropertiesDeltas.self,
            ##"{"purchases":[{"amount":"0.99","iso":"USD","count":2,"sku":"com.example.coins100"},{"amount":"0.99","iso":"USD","count":2,"sku":"com.example.coins100"}],"session_count":6,"session_time":0}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of Subscription is read and written whole`() throws {
        let example = try written(
            OneSignal.Subscription.self,
            ##"{"notification_types":1,"device_model":"iPhone14,2","app_version":"1.0.0","web_p256":"BM5-r8DauQXOb2E-3PgLPjSvjT0Ao9v5oJhw8bZ0cW7Vh6BbmPYcqbbCEJ1P2sK0hZ7HxSh9zGyU5pQk1jJmZ8A","net_type":9,"type":"iOSPush","device_os":"17.1","enabled":true,"session_time":60,"test_type":7,"token":"d5d4d1a8-1c9e-42fb-b3f2-56d3a5a9a8b7","carrier":"Verizon","session_count":1,"web_auth":"5DUmpGmLuTxWCLj5lJpwLQ","rooted":true,"id":"e4e87830-b954-4363-b7bc-1f01dbaee5c8","sdk":"5.2.0"}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of User is read and written whole`() throws {
        let example = try written(
            OneSignal.User.self,
            ##"{"subscriptions":[{"notification_types":1,"device_model":"iPhone14,2","app_version":"1.0.0","web_p256":"BM5-r8DauQXOb2E-3PgLPjSvjT0Ao9v5oJhw8bZ0cW7Vh6BbmPYcqbbCEJ1P2sK0hZ7HxSh9zGyU5pQk1jJmZ8A","net_type":9,"type":"iOSPush","device_os":"17.1","enabled":true,"session_time":60,"test_type":7,"token":"d5d4d1a8-1c9e-42fb-b3f2-56d3a5a9a8b7","carrier":"Verizon","session_count":1,"web_auth":"5DUmpGmLuTxWCLj5lJpwLQ","rooted":true,"id":"e4e87830-b954-4363-b7bc-1f01dbaee5c8","sdk":"5.2.0"},{"notification_types":1,"device_model":"iPhone14,2","app_version":"1.0.0","web_p256":"BM5-r8DauQXOb2E-3PgLPjSvjT0Ao9v5oJhw8bZ0cW7Vh6BbmPYcqbbCEJ1P2sK0hZ7HxSh9zGyU5pQk1jJmZ8A","net_type":9,"type":"iOSPush","device_os":"17.1","enabled":true,"session_time":60,"test_type":7,"token":"d5d4d1a8-1c9e-42fb-b3f2-56d3a5a9a8b7","carrier":"Verizon","session_count":1,"web_auth":"5DUmpGmLuTxWCLj5lJpwLQ","rooted":true,"id":"e4e87830-b954-4363-b7bc-1f01dbaee5c8","sdk":"5.2.0"}],"identity":{"external_id":"YOUR_USER_EXTERNAL_ID"},"properties":{"country":"US","purchases":[{"amount":"0.99","iso":"USD","count":2,"sku":"com.example.coins100"},{"amount":"0.99","iso":"USD","count":2,"sku":"com.example.coins100"}],"ip":"203.0.113.10","timezone_id":"America/Los_Angeles","language":"en","first_active":1,"last_active":5,"lat":0.8008281904610115,"long":6.027456183070403,"tags":{"level":"10","vip":"true"},"amount_spent":5.637376656633329}}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of UpdateUserRequest is read and written whole`() throws {
        let example = try written(
            OneSignal.API.Apps.Users.By.Request.Update.self,
            ##"{"refresh_device_metadata":false,"deltas":{"purchases":[{"amount":"0.99","iso":"USD","count":2,"sku":"com.example.coins100"},{"amount":"0.99","iso":"USD","count":2,"sku":"com.example.coins100"}],"session_count":6,"session_time":0},"properties":{"country":"US","purchases":[{"amount":"0.99","iso":"USD","count":2,"sku":"com.example.coins100"},{"amount":"0.99","iso":"USD","count":2,"sku":"com.example.coins100"}],"ip":"203.0.113.10","timezone_id":"America/Los_Angeles","language":"en","first_active":1,"last_active":5,"lat":0.8008281904610115,"long":6.027456183070403,"tags":{"level":"10","vip":"true"},"amount_spent":5.637376656633329}}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of CreateNotificationSuccessResponse is read and written whole`() throws {
        let example = try written(OneSignal.CreateNotificationSuccessResponse.self, ##"{"external_id":"external_id","id":"id","errors":""}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of EstimateNotificationRecipientsSuccessResponse is read and written whole`() throws {
        let example = try written(
            OneSignal.EstimateNotificationRecipientsSuccessResponse.self,
            ##"{"mobile_suppressed":true,"uncapped_count":6,"count":0,"mobile_excluded_count":1,"cap_applied":true}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of EmailReputationResponse is read and written whole`() throws {
        let example = try written(
            OneSignal.EmailReputationResponse.self,
            ##"{"last_7_days":{"bounce_rate":0.02,"complaint_rate":0.001},"last_24_hours":{"bounce_rate":0.02,"complaint_rate":0.001},"last_30_days":{"bounce_rate":0.02,"complaint_rate":0.001}}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of EmailReputationWindow is read and written whole`() throws {
        let example = try written(OneSignal.EmailReputationWindow.self, ##"{"bounce_rate":0.02,"complaint_rate":0.001}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of EmailProviderMetricsResponse is read and written whole`() throws {
        let example = try written(
            OneSignal.EmailProviderMetricsResponse.self,
            ##"{"providers":[{"provider":"gmail","metrics":{"unique_opened":35,"complained":1,"delivered":95,"opened":40,"failed":5,"bounced":3,"sent":100,"clicked":10,"unique_clicked":8}},{"provider":"gmail","metrics":{"unique_opened":35,"complained":1,"delivered":95,"opened":40,"failed":5,"bounced":3,"sent":100,"clicked":10,"unique_clicked":8}}]}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of EmailProviderMetrics is read and written whole`() throws {
        let example = try written(
            OneSignal.EmailProviderMetrics.self,
            ##"{"provider":"gmail","metrics":{"unique_opened":35,"complained":1,"delivered":95,"opened":40,"failed":5,"bounced":3,"sent":100,"clicked":10,"unique_clicked":8}}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of EmailMetrics is read and written whole`() throws {
        let example = try written(OneSignal.EmailMetrics.self, ##"{"unique_opened":35,"complained":1,"delivered":95,"opened":40,"failed":5,"bounced":3,"sent":100,"clicked":10,"unique_clicked":8}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of EmailProviderMetricsTimeseriesResponse is read and written whole`() throws {
        let example = try written(
            OneSignal.EmailProviderMetricsTimeseriesResponse.self,
            ##"{"events":[{"date":"2026-08-01T00:00:00Z","metrics":{"unique_opened":35,"complained":1,"delivered":95,"opened":40,"failed":5,"bounced":3,"sent":100,"clicked":10,"unique_clicked":8}},{"date":"2026-08-01T00:00:00Z","metrics":{"unique_opened":35,"complained":1,"delivered":95,"opened":40,"failed":5,"bounced":3,"sent":100,"clicked":10,"unique_clicked":8}}]}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of EmailProviderMetricsEvent is read and written whole`() throws {
        let example = try written(
            OneSignal.EmailProviderMetricsEvent.self,
            ##"{"date":"2026-08-01T00:00:00Z","metrics":{"unique_opened":35,"complained":1,"delivered":95,"opened":40,"failed":5,"bounced":3,"sent":100,"clicked":10,"unique_clicked":8}}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of GenericSuccessBoolResponse is read and written whole`() throws {
        let example = try written(OneSignal.GenericSuccessBoolResponse.self, ##"{"success":true}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of NotificationHistorySuccessResponse is read and written whole`() throws {
        let example = try written(OneSignal.NotificationHistorySuccessResponse.self, ##"{"success":true,"destination_url":"destination_url"}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of CreateSegmentSuccessResponse is read and written whole`() throws {
        let example = try written(OneSignal.CreateSegmentSuccessResponse.self, ##"{"success":true,"id":"id"}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of ExportSubscriptionsSuccessResponse is read and written whole`() throws {
        let example = try written(OneSignal.ExportSubscriptionsSuccessResponse.self, ##"{"csv_file_url":"csv_file_url"}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of UpdateLiveActivitySuccessResponse is read and written whole`() throws {
        let example = try written(OneSignal.UpdateLiveActivitySuccessResponse.self, ##"{"id":"id"}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of StartLiveActivityRequest without its placeholders is read and written whole`() throws {
        let example = try written(
            OneSignal.API.Apps.Activities.Activity.Request.Update.self,
            ##"{"excluded_segments":["excluded_segments","excluded_segments"],"stale_date":0,"included_segments":["included_segments","included_segments"],"filters":[],"priority":6,"include_aliases":{"key":["include_aliases","include_aliases"]},"ios_relevance_score":1.4658129805029452,"event_updates":"{}","contents":{"de":"de","hi":"hi","fi":"fi","ru":"ru","pt":"pt","bg":"bg","lt":"lt","hr":"hr","lv":"lv","fr":"fr","hu":"hu","bs":"bs","zh-Hans":"zh-Hans","zh-Hant":"zh-Hant","ka":"ka","uk":"uk","sk":"sk","id":"id","ca":"ca","sr":"sr","sv":"sv","ko":"ko","ms":"ms","el":"el","en":"en","it":"it","zh":"zh","es":"es","et":"et","cs":"cs","ar":"ar","pa":"pa","vi":"vi","nb":"nb","th":"th","ja":"ja","fa":"fa","pl":"pl","da":"da","he":"he","ro":"ro","nl":"nl","tr":"tr"},"name":"name","activity_id":"activity_id","headings":{"de":"de","hi":"hi","fi":"fi","ru":"ru","pt":"pt","bg":"bg","lt":"lt","hr":"hr","lv":"lv","fr":"fr","hu":"hu","bs":"bs","zh-Hans":"zh-Hans","zh-Hant":"zh-Hant","ka":"ka","uk":"uk","sk":"sk","id":"id","ca":"ca","sr":"sr","sv":"sv","ko":"ko","ms":"ms","el":"el","en":"en","it":"it","zh":"zh","es":"es","et":"et","cs":"cs","ar":"ar","pa":"pa","vi":"vi","nb":"nb","th":"th","ja":"ja","fa":"fa","pl":"pl","da":"da","he":"he","ro":"ro","nl":"nl","tr":"tr"},"idempotency_key":"idempotency_key","event_attributes":"{}","include_subscription_ids":["include_subscription_ids","include_subscription_ids"],"event":"start"}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of StartLiveActivitySuccessResponse is read and written whole`() throws {
        let example = try written(OneSignal.StartLiveActivitySuccessResponse.self, ##"{"notification_id":"notification_id"}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of CreateTemplateRequest is read and written whole`() throws {
        let example = try written(
            OneSignal.API.Templates.Request.Create.self,
            ##"{"isSMS":true,"email_body":"email_body","contents":{"de":"de","hi":"hi","fi":"fi","ru":"ru","pt":"pt","bg":"bg","lt":"lt","hr":"hr","lv":"lv","fr":"fr","hu":"hu","bs":"bs","zh-Hans":"zh-Hans","zh-Hant":"zh-Hant","ka":"ka","uk":"uk","sk":"sk","id":"id","ca":"ca","sr":"sr","sv":"sv","ko":"ko","ms":"ms","el":"el","en":"en","it":"it","zh":"zh","es":"es","et":"et","cs":"cs","ar":"ar","pa":"pa","vi":"vi","nb":"nb","th":"th","ja":"ja","fa":"fa","pl":"pl","da":"da","he":"he","ro":"ro","nl":"nl","tr":"tr"},"subtitle":{"de":"de","hi":"hi","fi":"fi","ru":"ru","pt":"pt","bg":"bg","lt":"lt","hr":"hr","lv":"lv","fr":"fr","hu":"hu","bs":"bs","zh-Hans":"zh-Hans","zh-Hant":"zh-Hant","ka":"ka","uk":"uk","sk":"sk","id":"id","ca":"ca","sr":"sr","sv":"sv","ko":"ko","ms":"ms","el":"el","en":"en","it":"it","zh":"zh","es":"es","et":"et","cs":"cs","ar":"ar","pa":"pa","vi":"vi","nb":"nb","th":"th","ja":"ja","fa":"fa","pl":"pl","da":"da","he":"he","ro":"ro","nl":"nl","tr":"tr"},"name":"name","isEmail":true,"email_bcc":["email_bcc","email_bcc","email_bcc","email_bcc","email_bcc"],"headings":{"de":"de","hi":"hi","fi":"fi","ru":"ru","pt":"pt","bg":"bg","lt":"lt","hr":"hr","lv":"lv","fr":"fr","hu":"hu","bs":"bs","zh-Hans":"zh-Hans","zh-Hant":"zh-Hant","ka":"ka","uk":"uk","sk":"sk","id":"id","ca":"ca","sr":"sr","sv":"sv","ko":"ko","ms":"ms","el":"el","en":"en","it":"it","zh":"zh","es":"es","et":"et","cs":"cs","ar":"ar","pa":"pa","vi":"vi","nb":"nb","th":"th","ja":"ja","fa":"fa","pl":"pl","da":"da","he":"he","ro":"ro","nl":"nl","tr":"tr"},"dynamic_content":"dynamic_content","app_id":"app_id","email_subject":"email_subject"}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of UpdateTemplateRequest is read and written whole`() throws {
        let example = try written(
            OneSignal.API.Templates.Request.Update.self,
            ##"{"isSMS":true,"email_body":"email_body","contents":{"de":"de","hi":"hi","fi":"fi","ru":"ru","pt":"pt","bg":"bg","lt":"lt","hr":"hr","lv":"lv","fr":"fr","hu":"hu","bs":"bs","zh-Hans":"zh-Hans","zh-Hant":"zh-Hant","ka":"ka","uk":"uk","sk":"sk","id":"id","ca":"ca","sr":"sr","sv":"sv","ko":"ko","ms":"ms","el":"el","en":"en","it":"it","zh":"zh","es":"es","et":"et","cs":"cs","ar":"ar","pa":"pa","vi":"vi","nb":"nb","th":"th","ja":"ja","fa":"fa","pl":"pl","da":"da","he":"he","ro":"ro","nl":"nl","tr":"tr"},"subtitle":{"de":"de","hi":"hi","fi":"fi","ru":"ru","pt":"pt","bg":"bg","lt":"lt","hr":"hr","lv":"lv","fr":"fr","hu":"hu","bs":"bs","zh-Hans":"zh-Hans","zh-Hant":"zh-Hant","ka":"ka","uk":"uk","sk":"sk","id":"id","ca":"ca","sr":"sr","sv":"sv","ko":"ko","ms":"ms","el":"el","en":"en","it":"it","zh":"zh","es":"es","et":"et","cs":"cs","ar":"ar","pa":"pa","vi":"vi","nb":"nb","th":"th","ja":"ja","fa":"fa","pl":"pl","da":"da","he":"he","ro":"ro","nl":"nl","tr":"tr"},"name":"name","isEmail":true,"email_bcc":["email_bcc","email_bcc","email_bcc","email_bcc","email_bcc"],"headings":{"de":"de","hi":"hi","fi":"fi","ru":"ru","pt":"pt","bg":"bg","lt":"lt","hr":"hr","lv":"lv","fr":"fr","hu":"hu","bs":"bs","zh-Hans":"zh-Hans","zh-Hant":"zh-Hant","ka":"ka","uk":"uk","sk":"sk","id":"id","ca":"ca","sr":"sr","sv":"sv","ko":"ko","ms":"ms","el":"el","en":"en","it":"it","zh":"zh","es":"es","et":"et","cs":"cs","ar":"ar","pa":"pa","vi":"vi","nb":"nb","th":"th","ja":"ja","fa":"fa","pl":"pl","da":"da","he":"he","ro":"ro","nl":"nl","tr":"tr"},"dynamic_content":"dynamic_content","email_subject":"email_subject"}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of TemplateResource is read and written whole`() throws {
        let example = try written(
            OneSignal.TemplateResource.self,
            ##"{"updated_at":"2000-01-23T04:56:07.000+00:00","name":"name","channel":"push","created_at":"2000-01-23T04:56:07.000+00:00","id":"id","content":{"key":""}}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of TemplatesListResponse is read and written whole`() throws {
        let example = try written(
            OneSignal.TemplatesListResponse.self,
            ##"{"templates":[{"updated_at":"2000-01-23T04:56:07.000+00:00","name":"name","channel":"push","created_at":"2000-01-23T04:56:07.000+00:00","id":"id","content":{"key":""}},{"updated_at":"2000-01-23T04:56:07.000+00:00","name":"name","channel":"push","created_at":"2000-01-23T04:56:07.000+00:00","id":"id","content":{"key":""}}]}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of CopyTemplateRequest is read and written whole`() throws {
        let example = try written(OneSignal.API.Templates.Request.CopyToApp.self, ##"{"target_app_id":"target_app_id"}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of PropertiesBody is read and written whole`() throws {
        let example = try written(
            OneSignal.PropertiesBody.self,
            ##"{"properties":{"country":"US","purchases":[{"amount":"0.99","iso":"USD","count":2,"sku":"com.example.coins100"},{"amount":"0.99","iso":"USD","count":2,"sku":"com.example.coins100"}],"ip":"203.0.113.10","timezone_id":"America/Los_Angeles","language":"en","first_active":1,"last_active":5,"lat":0.8008281904610115,"long":6.027456183070403,"tags":{"level":"10","vip":"true"},"amount_spent":5.637376656633329}}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of SubscriptionBody is read and written whole`() throws {
        let example = try written(
            OneSignal.SubscriptionBody.self,
            ##"{"subscription":{"notification_types":1,"device_model":"iPhone14,2","app_version":"1.0.0","web_p256":"BM5-r8DauQXOb2E-3PgLPjSvjT0Ao9v5oJhw8bZ0cW7Vh6BbmPYcqbbCEJ1P2sK0hZ7HxSh9zGyU5pQk1jJmZ8A","net_type":9,"type":"iOSPush","device_os":"17.1","enabled":true,"session_time":60,"test_type":7,"token":"d5d4d1a8-1c9e-42fb-b3f2-56d3a5a9a8b7","carrier":"Verizon","session_count":1,"web_auth":"5DUmpGmLuTxWCLj5lJpwLQ","rooted":true,"id":"e4e87830-b954-4363-b7bc-1f01dbaee5c8","sdk":"5.2.0"}}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of TransferSubscriptionRequestBody is read and written whole`() throws {
        let example = try written(OneSignal.API.Apps.Subscriptions.Owner.Request.Update.self, ##"{"identity":{"key":"identity"}}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of UserIdentityBody is read and written whole`() throws {
        let example = try written(OneSignal.UserIdentityBody.self, ##"{"identity":{"external_id":"YOUR_USER_EXTERNAL_ID"}}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of ExportEventsSuccessResponse is read and written whole`() throws {
        let example = try written(OneSignal.ExportEventsSuccessResponse.self, ##"{"csv_file_url":"csv_file_url"}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of CustomEvent is read and written whole`() throws {
        let example = try written(
            OneSignal.CustomEvent.self,
            ##"{"onesignal_id":"onesignal_id","payload":{"key":""},"name":"name","external_id":"external_id","timestamp":"2000-01-23T04:56:07.000+00:00"}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of CustomEventsRequest is read and written whole`() throws {
        let example = try written(
            OneSignal.API.Apps.Request.CustomEvents.self,
            ##"{"events":[{"onesignal_id":"onesignal_id","payload":{"key":""},"name":"name","external_id":"external_id","timestamp":"2000-01-23T04:56:07.000+00:00"},{"onesignal_id":"onesignal_id","payload":{"key":""},"name":"name","external_id":"external_id","timestamp":"2000-01-23T04:56:07.000+00:00"}]}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of ApiKeyToken is read and written whole`() throws {
        let example = try written(
            OneSignal.ApiKeyToken.self,
            ##"{"token_id":"token_id","updated_at":"updated_at","name":"name","created_at":"created_at","ip_allowlist_mode":"disabled","ip_allowlist":["ip_allowlist","ip_allowlist"]}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of ApiKeyTokensListResponse is read and written whole`() throws {
        let example = try written(
            OneSignal.ApiKeyTokensListResponse.self,
            ##"{"tokens":[{"token_id":"token_id","updated_at":"updated_at","name":"name","created_at":"created_at","ip_allowlist_mode":"disabled","ip_allowlist":["ip_allowlist","ip_allowlist"]},{"token_id":"token_id","updated_at":"updated_at","name":"name","created_at":"created_at","ip_allowlist_mode":"disabled","ip_allowlist":["ip_allowlist","ip_allowlist"]}]}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of CreateApiKeyRequest is read and written whole`() throws {
        let example = try written(OneSignal.API.Apps.Auth.Tokens.Request.Create.self, ##"{"name":"name","ip_allowlist_mode":"disabled","ip_allowlist":["ip_allowlist","ip_allowlist"]}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of CreateApiKeyResponse is read and written whole`() throws {
        let example = try written(OneSignal.CreateApiKeyResponse.self, ##"{"token_id":"token_id","formatted_token":"formatted_token"}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of UpdateApiKeyRequest is read and written whole`() throws {
        let example = try written(OneSignal.API.Apps.Auth.Tokens.Request.Update.self, ##"{"name":"name","ip_allowlist_mode":"disabled","ip_allowlist":["ip_allowlist","ip_allowlist"]}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of AuditLogActor is read and written whole`() throws {
        let example = try written(OneSignal.AuditLogActor.self, ##"{"metadata":"{}","name":"name","id":"id","type":"type","email":"email"}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of AuditLogTarget is read and written whole`() throws {
        let example = try written(OneSignal.AuditLogTarget.self, ##"{"metadata":"{}","name":"name","id":"id","type":"type"}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of AuditLogContext is read and written whole`() throws {
        let example = try written(OneSignal.AuditLogContext.self, ##"{"country":"country","metadata":"{}","ip":"ip","user_agent":"user_agent"}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of AuditLogEvent is read and written whole`() throws {
        let example = try written(
            OneSignal.AuditLogEvent.self,
            ##"{"actor":{"metadata":"{}","name":"name","id":"id","type":"type","email":"email"},"occurred_at":"occurred_at","metadata":"{}","organization_id":"organization_id","context":{"country":"country","metadata":"{}","ip":"ip","user_agent":"user_agent"},"action":"action","id":"id","app_id":"app_id","targets":[{"metadata":"{}","name":"name","id":"id","type":"type"},{"metadata":"{}","name":"name","id":"id","type":"type"}],"version":0}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of ListAuditLogsSuccessResponse is read and written whole`() throws {
        let example = try written(
            OneSignal.ListAuditLogsSuccessResponse.self,
            ##"{"next_cursor":"next_cursor","has_more":true,"audit_logs":[{"actor":{"metadata":"{}","name":"name","id":"id","type":"type","email":"email"},"occurred_at":"occurred_at","metadata":"{}","organization_id":"organization_id","context":{"country":"country","metadata":"{}","ip":"ip","user_agent":"user_agent"},"action":"action","id":"id","app_id":"app_id","targets":[{"metadata":"{}","name":"name","id":"id","type":"type"},{"metadata":"{}","name":"name","id":"id","type":"type"}],"version":0},{"actor":{"metadata":"{}","name":"name","id":"id","type":"type","email":"email"},"occurred_at":"occurred_at","metadata":"{}","organization_id":"organization_id","context":{"country":"country","metadata":"{}","ip":"ip","user_agent":"user_agent"},"action":"action","id":"id","app_id":"app_id","targets":[{"metadata":"{}","name":"name","id":"id","type":"type"},{"metadata":"{}","name":"name","id":"id","type":"type"}],"version":0}]}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of JourneySchedule is read and written whole`() throws {
        let example = try written(OneSignal.JourneySchedule.self, ##"{"start_at":"start_at","error":"error","stop_at":"stop_at"}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of JourneyReentryRules is read and written whole`() throws {
        let example = try written(OneSignal.JourneyReentryRules.self, ##"{"duration_seconds":600}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of JourneyEventAttribute is read and written whole`() throws {
        let example = try written(OneSignal.JourneyEventAttribute.self, ##"{"value":"value","key":"key","operator":"equal"}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of JourneyAudience is read and written whole`() throws {
        let example = try written(
            OneSignal.JourneyAudience.self,
            ##"{"future_additions_only":true,"kind":"segment","included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]]}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of JourneyEarlyExit is read and written whole`() throws {
        let example = try written(
            OneSignal.JourneyEarlyExit.self,
            ##"{"rules":{"on_segment":{"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"]},"on_event":{"name":"name"},"when_not_in_audience":true,"on_session":true},"tag_on_early_exit":{"key":"tag_on_early_exit"}}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of JourneyTimeWindow without its placeholders is read and written whole`() throws {
        let example = try written(OneSignal.JourneyTimeWindow.self, ##"{"day_of_week":4}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of JourneyCondition is read and written whole`() throws {
        let example = try written(
            OneSignal.JourneyCondition.self,
            ##"{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of JourneyWaitUntilExpiration is read and written whole`() throws {
        let example = try written(OneSignal.JourneyWaitUntilExpiration.self, ##"{"duration_seconds":17789868,"exits":true}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of JourneyNode without its placeholders is read and written whole`() throws {
        let example = try written(
            OneSignal.JourneyNode.self,
            ##"{"annotation":"annotation","duration_seconds":2527224,"relative_to":"schedule_in_timezone","assignments":{"key":"assignments"},"kind":"wait","windows":[{"day_of_week":4},{"day_of_week":4}],"time_zone":"time_zone","use_user_time_zone":true,"branches":[{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"},{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"}],"client_node_id":"client_node_id","iam_id":"iam_id","randomize_on_entry":true,"webhook_id":"webhook_id","template_id":"template_id","expiration":{"duration_seconds":17789868,"exits":true},"id":"id","user_ttl_seconds":314780941}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of JourneyBranch without its placeholders is read and written whole`() throws {
        let example = try written(
            OneSignal.JourneyBranch.self,
            ##"{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of Journey without its placeholders is read and written whole`() throws {
        let example = try written(
            OneSignal.Journey.self,
            ##"{"audience":{"future_additions_only":true,"kind":"segment","included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]]},"archived_at":"archived_at","description":"description","created_at":"created_at","early_exit":{"rules":{"on_segment":{"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"]},"on_event":{"name":"name"},"when_not_in_audience":true,"on_session":true},"tag_on_early_exit":{"key":"tag_on_early_exit"}},"created_source":"created_source","schedule":{"start_at":"start_at","error":"error","stop_at":"stop_at"},"concurrency_key":"concurrency_key","nodes":[{"annotation":"annotation","duration_seconds":2527224,"relative_to":"schedule_in_timezone","assignments":{"key":"assignments"},"kind":"wait","windows":[{"day_of_week":4},{"day_of_week":4}],"time_zone":"time_zone","use_user_time_zone":true,"branches":[{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"},{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"}],"client_node_id":"client_node_id","iam_id":"iam_id","randomize_on_entry":true,"webhook_id":"webhook_id","template_id":"template_id","expiration":{"duration_seconds":17789868,"exits":true},"id":"id","user_ttl_seconds":314780941},{"annotation":"annotation","duration_seconds":2527224,"relative_to":"schedule_in_timezone","assignments":{"key":"assignments"},"kind":"wait","windows":[{"day_of_week":4},{"day_of_week":4}],"time_zone":"time_zone","use_user_time_zone":true,"branches":[{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"},{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"}],"client_node_id":"client_node_id","iam_id":"iam_id","randomize_on_entry":true,"webhook_id":"webhook_id","template_id":"template_id","expiration":{"duration_seconds":17789868,"exits":true},"id":"id","user_ttl_seconds":314780941}],"updated_at":"updated_at","name":"name","started_at":"started_at","id":"id","state":"draft","reentry_rules":{"duration_seconds":600},"app_id":"app_id"}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of JourneyListAudience is read and written whole`() throws {
        let example = try written(OneSignal.JourneyListAudience.self, ##"{"kind":"segment"}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of JourneyListItem is read and written whole`() throws {
        let example = try written(
            OneSignal.JourneyListItem.self,
            ##"{"schedule":{"start_at":"start_at","error":"error","stop_at":"stop_at"},"audience":{"kind":"segment"},"updated_at":"updated_at","archived_at":"archived_at","name":"name","created_at":"created_at","started_at":"started_at","created_source":"created_source","id":"id","state":"draft","reentry_rules":{"duration_seconds":600},"app_id":"app_id"}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of JourneyListResponse is read and written whole`() throws {
        let example = try written(
            OneSignal.JourneyListResponse.self,
            ##"{"journeys":[{"schedule":{"start_at":"start_at","error":"error","stop_at":"stop_at"},"audience":{"kind":"segment"},"updated_at":"updated_at","archived_at":"archived_at","name":"name","created_at":"created_at","started_at":"started_at","created_source":"created_source","id":"id","state":"draft","reentry_rules":{"duration_seconds":600},"app_id":"app_id"},{"schedule":{"start_at":"start_at","error":"error","stop_at":"stop_at"},"audience":{"kind":"segment"},"updated_at":"updated_at","archived_at":"archived_at","name":"name","created_at":"created_at","started_at":"started_at","created_source":"created_source","id":"id","state":"draft","reentry_rules":{"duration_seconds":600},"app_id":"app_id"}],"next_cursor":"next_cursor","has_more":true}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of CreateJourneyRequest without its placeholders is read and written whole`() throws {
        let example = try written(
            OneSignal.API.Apps.Journeys.Request.Create.self,
            ##"{"schedule":{"start_at":"start_at","error":"error","stop_at":"stop_at"},"audience":{"future_additions_only":true,"kind":"segment","included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]]},"nodes":[{"annotation":"annotation","duration_seconds":2527224,"relative_to":"schedule_in_timezone","assignments":{"key":"assignments"},"kind":"wait","windows":[{"day_of_week":4},{"day_of_week":4}],"time_zone":"time_zone","use_user_time_zone":true,"branches":[{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"},{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"}],"client_node_id":"client_node_id","iam_id":"iam_id","randomize_on_entry":true,"webhook_id":"webhook_id","template_id":"template_id","expiration":{"duration_seconds":17789868,"exits":true},"id":"id","user_ttl_seconds":314780941},{"annotation":"annotation","duration_seconds":2527224,"relative_to":"schedule_in_timezone","assignments":{"key":"assignments"},"kind":"wait","windows":[{"day_of_week":4},{"day_of_week":4}],"time_zone":"time_zone","use_user_time_zone":true,"branches":[{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"},{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"}],"client_node_id":"client_node_id","iam_id":"iam_id","randomize_on_entry":true,"webhook_id":"webhook_id","template_id":"template_id","expiration":{"duration_seconds":17789868,"exits":true},"id":"id","user_ttl_seconds":314780941}],"name":"name","description":"description","early_exit":{"rules":{"on_segment":{"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"]},"on_event":{"name":"name"},"when_not_in_audience":true,"on_session":true},"tag_on_early_exit":{"key":"tag_on_early_exit"}},"reentry_rules":{"duration_seconds":600}}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of DuplicateJourneyOverrides without its placeholders is read and written whole`() throws {
        let example = try written(
            OneSignal.DuplicateJourneyOverrides.self,
            ##"{"schedule":{"start_at":"start_at","error":"error","stop_at":"stop_at"},"audience":{"future_additions_only":true,"kind":"segment","included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]]},"nodes":[{"annotation":"annotation","duration_seconds":2527224,"relative_to":"schedule_in_timezone","assignments":{"key":"assignments"},"kind":"wait","windows":[{"day_of_week":4},{"day_of_week":4}],"time_zone":"time_zone","use_user_time_zone":true,"branches":[{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"},{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"}],"client_node_id":"client_node_id","iam_id":"iam_id","randomize_on_entry":true,"webhook_id":"webhook_id","template_id":"template_id","expiration":{"duration_seconds":17789868,"exits":true},"id":"id","user_ttl_seconds":314780941},{"annotation":"annotation","duration_seconds":2527224,"relative_to":"schedule_in_timezone","assignments":{"key":"assignments"},"kind":"wait","windows":[{"day_of_week":4},{"day_of_week":4}],"time_zone":"time_zone","use_user_time_zone":true,"branches":[{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"},{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"}],"client_node_id":"client_node_id","iam_id":"iam_id","randomize_on_entry":true,"webhook_id":"webhook_id","template_id":"template_id","expiration":{"duration_seconds":17789868,"exits":true},"id":"id","user_ttl_seconds":314780941}],"name":"name","description":"description","early_exit":{"rules":{"on_segment":{"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"]},"on_event":{"name":"name"},"when_not_in_audience":true,"on_session":true},"tag_on_early_exit":{"key":"tag_on_early_exit"}},"reentry_rules":{"duration_seconds":600}}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of DuplicateJourneyRequest without its placeholders is read and written whole`() throws {
        let example = try written(
            OneSignal.API.Apps.Journeys.Request.Duplicate.self,
            ##"{"overrides":{"schedule":{"start_at":"start_at","error":"error","stop_at":"stop_at"},"audience":{"future_additions_only":true,"kind":"segment","included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]]},"nodes":[{"annotation":"annotation","duration_seconds":2527224,"relative_to":"schedule_in_timezone","assignments":{"key":"assignments"},"kind":"wait","windows":[{"day_of_week":4},{"day_of_week":4}],"time_zone":"time_zone","use_user_time_zone":true,"branches":[{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"},{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"}],"client_node_id":"client_node_id","iam_id":"iam_id","randomize_on_entry":true,"webhook_id":"webhook_id","template_id":"template_id","expiration":{"duration_seconds":17789868,"exits":true},"id":"id","user_ttl_seconds":314780941},{"annotation":"annotation","duration_seconds":2527224,"relative_to":"schedule_in_timezone","assignments":{"key":"assignments"},"kind":"wait","windows":[{"day_of_week":4},{"day_of_week":4}],"time_zone":"time_zone","use_user_time_zone":true,"branches":[{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"},{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"}],"client_node_id":"client_node_id","iam_id":"iam_id","randomize_on_entry":true,"webhook_id":"webhook_id","template_id":"template_id","expiration":{"duration_seconds":17789868,"exits":true},"id":"id","user_ttl_seconds":314780941}],"name":"name","description":"description","early_exit":{"rules":{"on_segment":{"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"]},"on_event":{"name":"name"},"when_not_in_audience":true,"on_session":true},"tag_on_early_exit":{"key":"tag_on_early_exit"}},"reentry_rules":{"duration_seconds":600}}}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of UpdateJourneyRequest without its placeholders is read and written whole`() throws {
        let example = try written(
            OneSignal.API.Apps.Journeys.Request.Update.self,
            ##"{"schedule":{"start_at":"start_at","error":"error","stop_at":"stop_at"},"audience":{"future_additions_only":true,"kind":"segment","included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]]},"concurrency_key":"concurrency_key","nodes":[{"annotation":"annotation","duration_seconds":2527224,"relative_to":"schedule_in_timezone","assignments":{"key":"assignments"},"kind":"wait","windows":[{"day_of_week":4},{"day_of_week":4}],"time_zone":"time_zone","use_user_time_zone":true,"branches":[{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"},{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"}],"client_node_id":"client_node_id","iam_id":"iam_id","randomize_on_entry":true,"webhook_id":"webhook_id","template_id":"template_id","expiration":{"duration_seconds":17789868,"exits":true},"id":"id","user_ttl_seconds":314780941},{"annotation":"annotation","duration_seconds":2527224,"relative_to":"schedule_in_timezone","assignments":{"key":"assignments"},"kind":"wait","windows":[{"day_of_week":4},{"day_of_week":4}],"time_zone":"time_zone","use_user_time_zone":true,"branches":[{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"},{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"}],"client_node_id":"client_node_id","iam_id":"iam_id","randomize_on_entry":true,"webhook_id":"webhook_id","template_id":"template_id","expiration":{"duration_seconds":17789868,"exits":true},"id":"id","user_ttl_seconds":314780941}],"name":"name","description":"description","early_exit":{"rules":{"on_segment":{"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"]},"on_event":{"name":"name"},"when_not_in_audience":true,"on_session":true},"tag_on_early_exit":{"key":"tag_on_early_exit"}},"reentry_rules":{"duration_seconds":600},"state":"draft"}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of UpdateJourneyNodeRequest without its placeholders is read and written whole`() throws {
        let example = try written(
            OneSignal.API.Apps.Journeys.Nodes.Request.Update.self,
            ##"{"annotation":"annotation","duration_seconds":2527224,"relative_to":"schedule_in_timezone","assignments":{"key":"assignments"},"windows":[{"day_of_week":4},{"day_of_week":4}],"time_zone":"time_zone","use_user_time_zone":true,"branches":[{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"},{"condition":{"kind":"segment_membership","entry_event_match_attributes":["{}","{}"],"included_segment_ids":["included_segment_ids","included_segment_ids"],"excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"name":"name","action":"received","attributes":[[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}],[{"value":"value","key":"key","operator":"equal"},{"value":"value","key":"key","operator":"equal"}]],"sending_node_id":"sending_node_id","client_node_id":"client_node_id"},"nodes":[],"weight":59.621339166831824,"id":"id"}],"client_node_id":"client_node_id","concurrency_key":"concurrency_key","iam_id":"iam_id","randomize_on_entry":true,"webhook_id":"webhook_id","template_id":"template_id","expiration":{"duration_seconds":17789868,"exits":true},"user_ttl_seconds":1294386359}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of JourneyMessageStats is read and written whole`() throws {
        let example = try written(OneSignal.JourneyMessageStats.self, ##"{"totals":{"key":7.061401241503109}}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of JourneyNodeStats is read and written whole`() throws {
        let example = try written(OneSignal.JourneyNodeStats.self, ##"{"waiting":5,"kind":"wait","exited_early":2,"message_stats":{"totals":{"key":7.061401241503109}},"completed":5}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of JourneyBranchStats is read and written whole`() throws {
        let example = try written(OneSignal.JourneyBranchStats.self, ##"{"completed":9}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of JourneyStats is read and written whole`() throws {
        let example = try written(
            OneSignal.JourneyStats.self,
            ##"{"nodes":{"key":{"waiting":5,"kind":"wait","exited_early":2,"message_stats":{"totals":{"key":7.061401241503109}},"completed":5}},"started":0,"exited_early":1,"id":"id","completed":6,"branches":{"key":{"completed":9}}}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of JourneySchemaResponse is read and written whole`() throws {
        let example = try written(OneSignal.JourneySchemaResponse.self, ##"{"schema":{"key":""},"document":"body","operation":"create"}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of InAppMessageTriggerCondition is read and written whole`() throws {
        let example = try written(OneSignal.InAppMessageTriggerCondition.self, ##"{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of InAppMessageTriggerSet is read and written whole`() throws {
        let example = try written(
            OneSignal.InAppMessageTriggerSet.self,
            ##"{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of InAppMessageListItem is read and written whole`() throws {
        let example = try written(
            OneSignal.InAppMessageListItem.self,
            ##"{"start_time":"start_time","is_active":true,"label_ids":["label_ids","label_ids"],"name":"name","end_time":"end_time","created_at":"created_at","created_source":"api","id":"id","app_id":"app_id","enabled":true,"status":"scheduled"}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of InAppMessageDetail is read and written whole`() throws {
        let example = try written(
            OneSignal.InAppMessageDetail.self,
            ##"{"is_active":true,"label_ids":["label_ids","label_ids"],"end_time":"end_time","excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"created_at":"created_at","created_source":"api","redisplay_limit":1,"triggers":[{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]},{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]}],"enabled":true,"start_time":"start_time","display_duration":0,"included_segment_ids":["included_segment_ids","included_segment_ids"],"name":"name","html":"html","id":"id","app_id":"app_id","redisplay_delay":6,"status":"scheduled"}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of InAppMessageListPayload is read and written whole`() throws {
        let example = try written(
            OneSignal.InAppMessageListPayload.self,
            ##"{"offset":6,"total_count":1,"limit":0,"items":[{"start_time":"start_time","is_active":true,"label_ids":["label_ids","label_ids"],"name":"name","end_time":"end_time","created_at":"created_at","created_source":"api","id":"id","app_id":"app_id","enabled":true,"status":"scheduled"},{"start_time":"start_time","is_active":true,"label_ids":["label_ids","label_ids"],"name":"name","end_time":"end_time","created_at":"created_at","created_source":"api","id":"id","app_id":"app_id","enabled":true,"status":"scheduled"}]}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of InAppMessageListResponse is read and written whole`() throws {
        let example = try written(
            OneSignal.InAppMessageListResponse.self,
            ##"{"payload":{"offset":6,"total_count":1,"limit":0,"items":[{"start_time":"start_time","is_active":true,"label_ids":["label_ids","label_ids"],"name":"name","end_time":"end_time","created_at":"created_at","created_source":"api","id":"id","app_id":"app_id","enabled":true,"status":"scheduled"},{"start_time":"start_time","is_active":true,"label_ids":["label_ids","label_ids"],"name":"name","end_time":"end_time","created_at":"created_at","created_source":"api","id":"id","app_id":"app_id","enabled":true,"status":"scheduled"}]},"success":true}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of InAppMessageDetailResponse is read and written whole`() throws {
        let example = try written(
            OneSignal.InAppMessageDetailResponse.self,
            ##"{"payload":{"is_active":true,"label_ids":["label_ids","label_ids"],"end_time":"end_time","excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"created_at":"created_at","created_source":"api","redisplay_limit":1,"triggers":[{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]},{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]}],"enabled":true,"start_time":"start_time","display_duration":0,"included_segment_ids":["included_segment_ids","included_segment_ids"],"name":"name","html":"html","id":"id","app_id":"app_id","redisplay_delay":6,"status":"scheduled"},"success":true}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of InAppMessageIdPayload is read and written whole`() throws {
        let example = try written(OneSignal.InAppMessageIdPayload.self, ##"{"id":"id"}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of InAppMessageIdResponse is read and written whole`() throws {
        let example = try written(OneSignal.InAppMessageIdResponse.self, ##"{"payload":{"id":"id"},"success":true}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of InAppMessageDeleteResponse is read and written whole`() throws {
        let example = try written(OneSignal.InAppMessageDeleteResponse.self, ##"{"payload":{"success":true},"success":true}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of InAppMessageStatusPayload is read and written whole`() throws {
        let example = try written(OneSignal.InAppMessageStatusPayload.self, ##"{"status":"scheduled"}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of InAppMessageStatusResponse is read and written whole`() throws {
        let example = try written(OneSignal.InAppMessageStatusResponse.self, ##"{"payload":{"status":"scheduled"},"success":true}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of InAppMessageStatsRow is read and written whole`() throws {
        let example = try written(OneSignal.InAppMessageStatsRow.self, ##"{"page_name":"page_name","clicks":6,"impressions":0,"element_name":"element_name"}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of InAppMessageStatsPayload is read and written whole`() throws {
        let example = try written(
            OneSignal.InAppMessageStatsPayload.self,
            ##"{"stats":[{"page_name":"page_name","clicks":6,"impressions":0,"element_name":"element_name"},{"page_name":"page_name","clicks":6,"impressions":0,"element_name":"element_name"}]}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of InAppMessageStatsResponse is read and written whole`() throws {
        let example = try written(
            OneSignal.InAppMessageStatsResponse.self,
            ##"{"payload":{"stats":[{"page_name":"page_name","clicks":6,"impressions":0,"element_name":"element_name"},{"page_name":"page_name","clicks":6,"impressions":0,"element_name":"element_name"}]},"success":true}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of CreateInAppMessageInput is read and written whole`() throws {
        let example = try written(
            OneSignal.CreateInAppMessageInput.self,
            ##"{"start_time":"start_time","display_duration":0,"included_segment_ids":["included_segment_ids","included_segment_ids"],"name":"YOUR_IN_APP_MESSAGE_NAME","end_time":"end_time","excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"html":"html","redisplay_limit":1,"triggers":[{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]},{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]},{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]},{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]},{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]}],"redisplay_delay":6}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of CreateInAppMessageRequest is read and written whole`() throws {
        let example = try written(
            OneSignal.API.Apps.InAppMessages.Request.Create.self,
            ##"{"is_draft":true,"in_app_message":{"start_time":"start_time","display_duration":0,"included_segment_ids":["included_segment_ids","included_segment_ids"],"name":"YOUR_IN_APP_MESSAGE_NAME","end_time":"end_time","excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"html":"html","redisplay_limit":1,"triggers":[{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]},{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]},{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]},{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]},{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]}],"redisplay_delay":6}}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of UpdateInAppMessageInput is read and written whole`() throws {
        let example = try written(
            OneSignal.UpdateInAppMessageInput.self,
            ##"{"start_time":"start_time","display_duration":0,"included_segment_ids":["included_segment_ids","included_segment_ids"],"name":"YOUR_IN_APP_MESSAGE_NAME","end_time":"end_time","excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"html":"html","redisplay_limit":1,"triggers":[{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]},{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]},{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]},{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]},{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]}],"redisplay_delay":6}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of UpdateInAppMessageRequest is read and written whole`() throws {
        let example = try written(
            OneSignal.API.Apps.InAppMessages.Request.Replace.self,
            ##"{"is_draft":true,"in_app_message":{"start_time":"start_time","display_duration":0,"included_segment_ids":["included_segment_ids","included_segment_ids"],"name":"YOUR_IN_APP_MESSAGE_NAME","end_time":"end_time","excluded_segment_ids":["excluded_segment_ids","excluded_segment_ids"],"html":"html","redisplay_limit":1,"triggers":[{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]},{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]},{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]},{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]},{"id":"id","conditions":[{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"},{"kind":"custom","property":"property","id":"id","value":"","operator":"greater"}]}],"redisplay_delay":6}}"##
        )

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}

extension `OneSignal.API Tests` {
    @Test
    func `the description's example of SetInAppMessageEnabledRequest is read and written whole`() throws {
        let example = try written(OneSignal.API.Apps.InAppMessages.SetEnabled.Request.Replace.self, ##"{"enabled":true}"##)

        #expect(equivalent(example.written, example.read), "\(example.written)")
    }
}
