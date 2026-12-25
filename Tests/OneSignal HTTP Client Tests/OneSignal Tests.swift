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
    import Synchronization
    import Testing

    extension OneSignal.Token {
        @Suite
        struct Test {
            @Suite
            struct Integration {}
        }
    }

    extension OneSignal.Token.Test.Integration {
        static let message = OneSignal.API.Notifications.Request.Create(appId: "app", includedSegments: ["Subscribed Users"], contents: .init(en: "Hello."))

        @Test(.timeLimit(.minutes(1)))
        func `a notification is a POST of JSON to OneSignal's origin with the key`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"id":"one"}"#.utf8.map(Byte.init(bitPattern:)))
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
                Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"app_id":"app","included_segments":["Subscribed Users"],"contents":{"en":"Hello."}}"#
            )
        }

        @Test(.timeLimit(.minutes(1)))
        func `an export asks for its app in the query`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"csv_file_url":"https://example.com/a.csv.gz"}"#.utf8.map(Byte.init(bitPattern:)))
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

        @Test(
            .timeLimit(.minutes(1)),
            arguments: [
                #"{"errors":["no recipients"]}"#,
                #"{"errors":[{"code":"invalid","title":"no recipients"}]}"#,
                #"{"errors":"no recipients"}"#,
            ]
        )
        func `each shape of error gives its words as the reason`(body: Swift.String) async throws {
            let network = HTTP.Client.answered { _ in
                HTTP.Router.Response(status: .badRequest, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            }
            let api = OneSignal.API(over: try OneSignal.client(token: "secret", over: network))

            await #expect(throws: OneSignal.Failure.refused(.badRequest, reason: "no recipients")) {
                _ = try await api.notifications.create(Self.message)
            }
        }
    }
#endif
