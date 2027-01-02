#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import OneSignal
    import OneSignal_HTTP_Client
    import OneSignal_Test_Support
    import Standard_Library_Extensions_Test_Support
    import Synchronization
    import Testing

    @Suite
    struct `OneSignal Tests` {}

    extension `OneSignal Tests` {
        static let message = OneSignal.API.Notifications.Request.Create(appId: "app", includedSegments: ["Subscribed Users"], contents: .init(en: "Hello."))

        @Test(.hang)
        func `a notification is a POST of JSON to OneSignal's origin with the key`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: [Byte](utf8: #"{"id":"one"}"#))
            }
            let api = OneSignal.API(over: try OneSignal.client(token: "secret", over: network))

            let reply = try await api.notifications.create(Self.message)

            let request = try #require(asked.withLock { $0.first })
            #expect(reply.id == "one")
            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.onesignal.com/notifications")
            #expect(request.headers[OneSignal.Token.field].first?.text == "Key secret")
            #expect(request.headers[.contentType].first?.text == "application/json")
            #expect(request.headers[.init(unchecked: "Accept")].first?.text == "application/json")
            #expect(
                Swift::String(decoding: request.content ?? [], as: UTF8.self)
                    == #"{"app_id":"app","included_segments":["Subscribed Users"],"contents":{"en":"Hello."}}"#
            )
        }

        @Test(.hang)
        func `an export asks for its app in the query`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: [Byte](utf8: #"{"csv_file_url":"https://example.com/a.csv.gz"}"#))
            }
            let api = OneSignal.API(over: try OneSignal.client(token: "secret", over: network))

            _ = try await api.players.csvExport.create(.init(appId: "app"), .init())

            let request = try #require(asked.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.onesignal.com/players/csv_export?app_id=app")
        }

        @Test
        func `a call is named by its type and read back from its request`() throws {
            let call: OneSignal.API.Call = .notifications(.create(Self.message))

            #expect(try OneSignal.API.Laws.reads(call))
        }

        @Test(.hang)
        func `a notification sent through the wire is answered as the implementation answers it`() async {
            let implementation = OneSignal.API(sending: { _ in
                HTTP.Router.Response(status: .ok, headers: [], content: [Byte](utf8: #"{"id":"one"}"#))
            })

            #expect(await OneSignal.API.Laws.answers(Self.message, as: implementation))
        }

        @Test(
            .hang,
            arguments: [
                #"{"errors":["no recipients"]}"#,
                #"{"errors":[{"code":"invalid","title":"no recipients"}]}"#,
                #"{"errors":"no recipients"}"#,
            ]
        )
        func `each shape of error gives its words as the reason`(body: Swift.String) async throws {
            let network = HTTP.Client.answered { _ in
                HTTP.Router.Response(status: .badRequest, headers: [], content: [Byte](utf8: body))
            }
            let api = OneSignal.API(over: try OneSignal.client(token: "secret", over: network))

            await #expect(throws: OneSignal.Failure.refused(.badRequest, reason: "no recipients")) {
                _ = try await api.notifications.create(Self.message)
            }
        }
        @Test(.hang)
        func `a network that fails and a reply that cannot be read are failures of their own`() async throws {
            let silent = HTTP.Client(send: { _ throws(HTTP.Client.Error) in throw .unreachable })
            let empty = HTTP.Client.answered { _ in HTTP.Router.Response(status: .ok, headers: [], content: []) }
            let unreached = OneSignal.API(over: try OneSignal.client(token: "secret", over: silent))
            let unread = OneSignal.API(over: try OneSignal.client(token: "secret", over: empty))

            await #expect(throws: OneSignal.Failure.unreachable) { _ = try await unreached.notifications.create(Self.message) }
            await #expect(throws: OneSignal.Failure.unreadable) { _ = try await unread.notifications.create(Self.message) }
        }

        @Test(arguments: ["no recipients", nil] as [Swift.String?])
        func `a refusal is written as the response it is read from`(reason: Swift.String?) throws {
            let failure = OneSignal.Failure.refused(.badRequest, reason: reason)
            var response = HTTP.Router.Response(status: .ok, headers: [], content: [])

            try OneSignal.Failure.refusal.serialize(failure, into: &response)

            #expect(response.status == .badRequest)
            #expect(try OneSignal.Failure.refusal.parse(&response) == failure)
        }

        @Test
        func `a failure that is no refusal is written as no response`() {
            var response = HTTP.Router.Response(status: .ok, headers: [], content: [])

            #expect(throws: HTTP.Router.Error.self) { try OneSignal.Failure.refusal.serialize(.unreachable, into: &response) }
        }

    }
#endif
